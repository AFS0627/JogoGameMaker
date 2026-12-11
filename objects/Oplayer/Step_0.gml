
if keyboard_check(vk_up) || keyboard_check(ord("W"))
{
    y -= velocidade;
    direcao = "up";
    sprite_index = SplayerCosta;
}
else if keyboard_check(vk_down) || keyboard_check(ord("S"))
{
    y += velocidade;
    direcao = "down";
    sprite_index = SplayerFrente;
}
else if keyboard_check(vk_left) || keyboard_check(ord("A"))
{
    x -= velocidade;
    direcao = "side";
    image_xscale = -1;
    sprite_index = SplayerLado;
}
else if keyboard_check(vk_right) || keyboard_check(ord("D"))
{
    x += velocidade;
    direcao = "side";
    image_xscale = 1;
    sprite_index = SplayerLado;
}

if !keyboard_check(vk_up)
&& !keyboard_check(vk_down)
&& !keyboard_check(vk_left)
&& !keyboard_check(vk_right)
&& !keyboard_check(ord("W"))
&& !keyboard_check(ord("A"))
&& !keyboard_check(ord("S"))
&& !keyboard_check(ord("D"))
{
    switch (direcao)
    {
        case "up":
            sprite_index = SplayerParadoCosta;
            break;

        case "down":
            sprite_index = SplayerParadoFrente;
            break;

        case "side":
            sprite_index = SplayerParadoLado;
            break;
    }
}