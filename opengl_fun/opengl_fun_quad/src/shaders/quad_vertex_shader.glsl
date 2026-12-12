#version 410 core

layout(location = 0) in vec2 vertex_Position;
layout(location = 1) in vec2 vertex_UV;

out vec2 TexCoord;

void main()
{
    gl_Position = vec4 (vertex_Position, 0.0, 1.0);
    TexCoord = vertex_UV;
}

