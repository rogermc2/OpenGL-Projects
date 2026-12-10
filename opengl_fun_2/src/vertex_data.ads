
with GL.Types;

package Vertex_Data is
   use  GL.Types;

   Gradient_Colour_Data : Singles.Vector3_Array (1 .. 3)
                           :=  [[1.0, 0.0, 0.0],
                                 [0.0, 1.0, 0.0],
                                 [0.0, 1.0, 0.1]];

    Gradient_Vertex_Data : Singles.Vector2_Array (1 .. 3)
                           :=  [[-1.0, -0.0],
                                 [-0.9, -0.4],
                                 [-0.3, -0.9]];

   Solid_Vertex_Data : Singles.Vector2_Array (1 .. 3)
                           :=  [[-0.1, -0.6],
                                 [-0.7, -0.6],
                                 [-0.4, -0.1]];
end Vertex_Data;
