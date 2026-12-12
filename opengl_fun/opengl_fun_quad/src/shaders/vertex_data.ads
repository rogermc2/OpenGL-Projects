
with GL.Types;

package Vertex_Data is
   use  GL.Types;
    
   --  Quad_Vertex_Data : Singles.Vector2_Array (1 .. 6) :=
   --           [[-1.0, -1.0],  -- Triangle 1: Bottom-Left
   --           [1.0,  -1.0],  -- Bottom-Right
   --           [1.0,   1.0],  -- Top-Right

   --           [-1.0, -1.0],  -- Triangle 2: Bottom-Left
   --           [1.0,   1.0],  -- Top-Right
   --           [-1.0,  1.0]]; -- Top-Left

   Quad_Vertex_Data : Singles.Vector2_Array (1 .. 6) :=
            [[0.0, 0.0],  -- Triangle 1: Bottom-Left
            [0.5,  0.0],  -- Bottom-Right
            [0.5,  0.5],  -- Top-Right

            [0.0, 0.0],  -- Triangle 2: Bottom-Left
            [0.5,  0.5],  -- Top-Right
            [0.0,  0.5]]; -- Top-Leftßå

   Quad_UV_Data : Singles.Vector2_Array (1 .. 6) :=
            [[0.0, 0.0],  -- Triangle 1: Bottom-Left
             [1.0, 0.0],  -- Bottom-Right
             [1.0, 1.0],  -- Top-Right

             [0.0, 0.0],  -- Triangle 2: Bottom-Left
             [1.0, 1.0],  -- Top-Right
             [0.0, 1.0]]; -- Top-Left

end Vertex_Data;
