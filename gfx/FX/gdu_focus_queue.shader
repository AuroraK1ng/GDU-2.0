Includes = { "buttonstate.fxh" }

VertexStruct QueueVertex
{
    float4 position : PDX_POSITION;
    float2 uv : TEXCOORD0;
};

VertexShader = {
    MainCode QueueTransform
    [[
        QueueVertex main(const VS_INPUT inputVertex)
        {
            QueueVertex result;
            result.position = mul(WorldViewProjectionMatrix, float4(inputVertex.vPosition, 1));
            result.uv = inputVertex.vTexCoord + Offset;
            return result;
        }
    ]]
}

PixelShader = {
    Samplers = {
        QueueTexture = {
            Index = 0
            MagFilter = "Linear"
            MinFilter = "Linear"
            MipFilter = "None"
            AddressU = "Clamp"
            AddressV = "Clamp"
        }
    }
    MainCode QueueNormal
    [[
        float4 main(QueueVertex vertex) : PDX_COLOR
        {
            return tex2D(QueueTexture, vertex.uv) * Color * float4(0.78, 0.78, 0.78, 1.0);
        }
    ]]
    MainCode QueueHover
    [[
        float4 main(QueueVertex vertex) : PDX_COLOR
        {
            return tex2D(QueueTexture, vertex.uv) * Color;
        }
    ]]
}

BlendState BlendState
{
    BlendEnable = yes
    SourceBlend = "src_alpha"
    DestBlend = "inv_src_alpha"
}

Effect Up { VertexShader = "QueueTransform" PixelShader = "QueueNormal" }
Effect Down { VertexShader = "QueueTransform" PixelShader = "QueueNormal" }
Effect Disable { VertexShader = "QueueTransform" PixelShader = "QueueNormal" }
Effect Over { VertexShader = "QueueTransform" PixelShader = "QueueHover" }
