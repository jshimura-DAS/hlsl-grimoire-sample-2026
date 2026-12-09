/*!
 * @brief チェッカーボードワイプ
 */

cbuffer cb : register(b0)
{
    float4x4 mvp;       // MVP行列
    float4 mulColor;    // 乗算カラー
};

cbuffer WipeCB : register(b1)
{
    float wipeSize;     // ワイプサイズ
};

struct VSInput
{
    float4 pos : POSITION;
    float2 uv  : TEXCOORD0;
};

struct PSInput
{
    float4 pos : SV_POSITION;
    float2 uv  : TEXCOORD0;
};

Texture2D<float4> colorTexture : register(t0); // カラーテクスチャ
sampler Sampler : register(s0);

PSInput VSMain(VSInput In)
{
    PSInput psIn;
    psIn.pos = mul(mvp, In.pos);
    psIn.uv = In.uv;
    return psIn;
}

float4 PSMain(PSInput In) : SV_Target0
{
    float4 color = colorTexture.Sample(Sampler, In.uv);

    // step-1 チェッカーボードワイプを実装する
    // 1.ピクセルのy座標を128で割って小数部分を切り捨て、行番号を求める
    float t = floor(In.pos.y / 128.0f);
    
    //2.行番号を２で割った余りを求める
    t = fmod(t, 2.0f);
    
    // 奇数業ならばX座標を64ずらして、縦じまのワイプの処理を行う
    //t = (int) fmod(In.pos.x + 64.0f * t, 128.0f);
    
    float2 center = float2(
        floor(In.pos.x / 128.0f) * 128.0f+64.0f,
        floor(In.pos.y / 128.0f) * 128.0f+64.0f
    );
    
    t = distance(In.pos.xy, center);
    // clip(t - wipeSize);
    color.r *= t/wipeSize;
    return color;
}
