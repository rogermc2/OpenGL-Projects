

package body Sprite_Types is

    function "=" (L, R : Texture) return Boolean is
    begin
        return R = L;
    end "=";

end Sprite_Types;