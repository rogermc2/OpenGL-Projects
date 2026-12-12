
with GL.Types;

package Vertex_Data is
   use  GL.Types;
    
   Quad_Vertex_Data : Singles.Vector2_Array (1 .. 6) :=
            [[-1.0, -1.0],  -- Triangle 1: Bottom-Left
            [1.0,  -1.0],  -- Bottom-Right
            [1.0,   1.0],  -- Top-Right

            [-1.0, -1.0],  -- Triangle 2: Bottom-Left
            [1.0,   1.0],  -- Top-Right
            [-1.0,  1.0]]; -- Top-Left

end Vertex_Data;
