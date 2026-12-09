
with GL.Types;

package Vertex_Data is
   use  GL.Types;

   Line_Vertex_Buffer_Data : Singles.Vector2_Array (1 .. 4)
                             :=  [[0.1, -0.6],
                                  [0.7, -0.6],
                                  [0.4, -0.1],
                                  [0.1, -0.6]];

   Row_Vertex_Buffer_Data : Singles.Vector2_Array (1 .. 3)
                             :=  [[0.1, -0.6],
                                   [0.7, -0.6],
                                   [0.4, -0.1]];
end Vertex_Data;
