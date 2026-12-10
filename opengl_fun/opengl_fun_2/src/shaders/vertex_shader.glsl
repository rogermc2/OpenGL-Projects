#version 410 core

layout(location = 0) in vec3 vertex_Position;
out vec4 VS_Colour;

void main()
{
	const vec4 colours [] = vec4 [3] (vec4 (1.0, 0.0, 0.0, 1.0),
                                        vec4 (0.0, 1.0, 0.0, 1.0),
                                        vec4 (0.0, 0.0, 0.1, 1.0));
    gl_Position.xyz = vertex_Position;
    gl_Position.w = 1.0;
	VS_Colour = colours [gl_VertexID];
}

