
with System;
with Interfaces; use Interfaces;

with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;
with Ada.Text_IO;

with GL.Pixels;
with GL.Objects.Textures.Targets; use GL.Objects.Textures.Targets;
with GL.Types; use GL.Types;

package body Load_BMP is

   type Byte_Array is array (Positive range <>) of Unsigned_8
     with Convention => C;
   type Signature_Array is array (1 .. 2) of Character;

   type BMP_Header is record
      --  BMP File Header (14 bytes: 0x00 .. 0x0D)
      Signature         : Signature_Array := ('B', 'M');
      File_Size         : Unsigned_32     := 0;
      Reserved_1        : Unsigned_16     := 0;
      Reserved_2        : Unsigned_16     := 0;
      Pixel_Data_Offset : Unsigned_32     := 54;

      --  DIB Header / BITMAPINFOHEADER (40 bytes: 0x0E .. 0x35)
      Header_Size       : Unsigned_32     := 40;
      Image_Width       : Integer_32      := 0;
      Image_Height      : Integer_32      := 0;
      Color_Planes      : Unsigned_16     := 1;
      Bits_Per_Pixel    : Unsigned_16     := 24;
      Compression       : Unsigned_32     := 0;
      Image_Size        : Unsigned_32     := 0;
      X_Pixels_Per_M    : Integer_32      := 0;
      Y_Pixels_Per_M    : Integer_32      := 0;
      Colors_Used       : Unsigned_32     := 0;
      Important_Colors  : Unsigned_32     := 0;
   end record
     with Bit_Order            => System.Low_Order_First,
          Scalar_Storage_Order => System.Low_Order_First,
          Size                 => 54 * 8;

   for BMP_Header use record
      --  BMP File Header
      Signature         at 16#00# range 0 .. 15;
      File_Size         at 16#02# range 0 .. 31;
      Reserved_1        at 16#06# range 0 .. 15;
      Reserved_2        at 16#08# range 0 .. 15;
      Pixel_Data_Offset at 16#0A# range 0 .. 31;

      --  DIB Header (BITMAPINFOHEADER)
      Header_Size       at 16#0E# range 0 .. 31;
      Image_Width       at 16#12# range 0 .. 31;
      Image_Height      at 16#16# range 0 .. 31;
      Color_Planes      at 16#1A# range 0 .. 15;
      Bits_Per_Pixel    at 16#1C# range 0 .. 15;
      Compression       at 16#1E# range 0 .. 31;
      Image_Size        at 16#22# range 0 .. 31;
      X_Pixels_Per_M    at 16#26# range 0 .. 31;
      Y_Pixels_Per_M    at 16#2A# range 0 .. 31;
      Colors_Used       at 16#2E# range 0 .. 31;
      Important_Colors  at 16#32# range 0 .. 31;
   end record;

   function Load_BMP_Texture (File_Name : String)
      return GL.Objects.Textures.Texture
   is
      File            : File_Type;
      Stream          : Stream_Access;
      Header          : BMP_Header;
      Tex             : GL.Objects.Textures.Texture;
      Bytes_Per_Pixel : Positive;
      Row_Stride      : Positive;
      Data_Size       : Positive;
      GL_Format       : GL.Pixels.Data_Format;
   begin
      Open (File, In_File, File_Name);
      Stream := Ada.Streams.Stream_IO.Stream (File);
      BMP_Header'Read (Stream, Header);
      if Header.Signature /= ('B', 'M') then
         Close (File);
         raise Constraint_Error with "Not a valid BMP file";
      end if;

      if Header.Compression /= 0 then
         Close (File);
         raise Constraint_Error with "Compressed BMPs are not supported";
      end if;

      Ada.Text_IO.Put_Line ("Line 91: Bytes_Per_Pixel: " & Bytes_Per_Pixel'Image);
      --  Determine pixel format (BMP stores channels in BGR/BGRA order)
      case Header.Bits_Per_Pixel is
         when 24 =>
            Bytes_Per_Pixel := 3;
            GL_Format       := GL.Pixels.BGR;
         when 32 =>
            Bytes_Per_Pixel := 4;
            GL_Format       := GL.Pixels.BGRA;
         when others =>
            Close (File);
            raise Constraint_Error with "Only 24-bit and 32-bit BMPs supported";
      end case;
      Ada.Text_IO.Put_Line ("Line 104: Bytes_Per_Pixel: " & Bytes_Per_Pixel'Image);

      --  Calculate 4-byte padded row stride and total buffer size
      --  Formula: ((Width * BPP + 31) / 32) * 4
      Row_Stride := ((Positive (Header.Image_Width) *
         Positive (Header.Bits_Per_Pixel) + 31) / 32) * 4;
      Data_Size := Row_Stride * Positive (abs Header.Image_Height);

      --  Seek to Pixel_Data_Offset (Stream_IO indices are 1-based)
      Set_Index (File, Positive_Count (Header.Pixel_Data_Offset) + 1);

      declare
         Pixel_Data : Byte_Array (1 .. Data_Size);
      begin
         Byte_Array'Read (Stream, Pixel_Data);
         Close (File);

         --  Initialize and upload to OpenGL
         Tex.Initialize_Id;
         GL.Objects.Textures.Targets.Texture_2D.Bind (Tex);

         --  Ensure that OpenGL unpack alignment matches
         --  BMP's 4-byte row padding
         GL.Pixels.Set_Unpack_Alignment (GL.Pixels.Even_Bytes);

         --  Set standard filtering parameters (required before rendering)
         GL.Objects.Textures.Targets.Texture_2D.Set_Minifying_Filter
         (GL.Objects.Textures.Linear);
         GL.Objects.Textures.Targets.Texture_2D.Set_Magnifying_Filter
         (GL.Objects.Textures.Linear);
         GL.Objects.Textures.Targets.Texture_2D.Set_X_Wrapping
          (GL.Objects.Textures.Clamp_To_Edge);
         GL.Objects.Textures.Targets.Texture_2D.Set_Y_Wrapping
          (GL.Objects.Textures.Clamp_To_Edge);

         GL.Objects.Textures.Targets.Texture_2D.Load_From_Data
           (Level           => 0,
            Internal_Format => GL.Pixels.RGBA8,
            Width           => GL.Types.Size (Header.Image_Width),
            Height          => GL.Types.Size (Header.Image_Height),
            Source_Format   => GL_Format,
            Source_Type     => GL.Pixels.Unsigned_Byte,
            Source          => GL.Objects.Textures.Image_Source
                                 (Pixel_Data (1)'Address));
         end;  --  declare block

      return Tex;

   exception
      when others =>
         if Is_Open (File) then
            Close (File);
         end if;
         raise;
   end Load_BMP_Texture;

end Load_BMP;
