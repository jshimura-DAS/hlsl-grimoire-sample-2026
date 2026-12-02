// 頂点シェーダーへの入力
struct VSInput
{
    float4 pos : POSITION;
    float2 uv  : TEXCOORD;
};

// 頂点シェーダーの出力
struct VSOutput
{
    float4 pos : SV_POSITION;
    float2 uv  : TEXCOORD;
};

sampler g_sampler : register(s0);
Texture2D g_texture : register(t0);

// step-9 頂点シェーダーを実装
VSOutput VSMain(VSInput In)
{
    VSOutput vsOut = (VSOutput) 0; // 出力変数を初期化
    
    vsOut.pos = In.pos;
    vsOut.uv = In.uv;
    return vsOut;
}

// step-10 ピクセルシェーダーを実装
float4 PSMain(VSOutput In) : SV_TARGET0
{
    // テクスチャの色を取得
    return g_texture.Sample(g_sampler, In.uv);
}
