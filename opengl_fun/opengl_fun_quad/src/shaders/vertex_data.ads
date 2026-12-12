
with GL.Types;

package Vertex_Data is
   use  GL.Types;

   --  Quad_Vertex_Data : Singles.Vector2_Array (1 .. 4) :=
   --     [[0.1, -0.1],  -- Bottom-Left
   --     [0.6, -0.1],   -- Bottom-Right
   --     [0.1, 0.6],    -- Top-Left
   --     [0.6, 0.6]];   -- Top-Right
      Quad_Vertex_Data : Singles.Vector2_Array (1 .. 4) :=
      [[0.1, -0.1],  -- Bottom-Left
      [1.0, -1.0],   -- Bottom-Right
      [-1.0, 1.0],    -- Top-Left
      [1.0, 1.0]];   -- Top-Right

end Vertex_Data;
