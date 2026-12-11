
with GL.Objects.Textures;

package Load_BMP is

    function Load_BMP_Texture (File_Name : String)
      return GL.Objects.Textures.Texture;

end Load_BMP;