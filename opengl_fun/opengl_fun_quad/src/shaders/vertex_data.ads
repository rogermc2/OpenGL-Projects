
with GL.Types;

package Vertex_Data is
   use  GL.Types;

   Line_Vertex_Buffer_Data : Singles.Vector3_Array (1 .. 6)
                             :=  [[0.1, -0.6, 0.0],
                                  [0.7, -0.6, 0.0],
                                  [0.7, -0.6, 0.0],
                                  [0.4, -0.1, 0.0],
                                  [0.4, -0.1, 0.0],
                                  [0.1, -0.6, 0.0]];

   Row_Vertex_Buffer_Data : Singles.Vector2_Array (1 .. 3)
                             :=  [[0.1, -0.6],
                                   [0.7, -0.6],
                                   [0.4, -0.1]];
end Vertex_Data;
