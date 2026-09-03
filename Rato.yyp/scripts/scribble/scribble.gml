/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 5DE3D3BE
/// @DnDArgument : "code" "/// Returns a Scribble text element corresponding to the input string$(13_10)/// If a text element with the same input string (and unique ID) has been cached, this function will return the cached text element$(13_10)/// $(13_10)/// @param string       The string to parse and, eventually, draw$(13_10)/// @param [uniqueID]   A unique identifier that can be used to distinguish this occurrence of the input string from other occurrences. Only necessary when you might be drawing the same string at the same time with different animation states$(13_10)$(13_10)function scribble()$(13_10){$(13_10)    var _string    = argument[0];$(13_10)    var _unique_id = (argument_count > 1)? string(argument[1]) : string(SCRIBBLE_DEFAULT_UNIQUE_ID);$(13_10)    $(13_10)    if (is_struct(_string) && (instanceof(_string) == "__scribble_class_element"))$(13_10)    {$(13_10)        __scribble_error("scribble() should not be used to access/draw text elements\nPlease instead call the .draw() method on a text element e.g. scribble(\"text\").draw(x, y);");$(13_10)    }$(13_10)    else$(13_10)    {$(13_10)        _string = string(_string);$(13_10)    }$(13_10)    $(13_10)    var _weak = global.__scribble_ecache_dict[$ _string + ":" + _unique_id];$(13_10)    if ((_weak == undefined) || !weak_ref_alive(_weak) || _weak.ref.__flushed)$(13_10)    {$(13_10)        return new __scribble_class_element(_string, _unique_id);$(13_10)    }$(13_10)    else$(13_10)    {$(13_10)        return _weak.ref;$(13_10)    }$(13_10)}"
/// Returns a Scribble text element corresponding to the input string
/// If a text element with the same input string (and unique ID) has been cached, this function will return the cached text element
/// 
/// @param string       The string to parse and, eventually, draw
/// @param [uniqueID]   A unique identifier that can be used to distinguish this occurrence of the input string from other occurrences. Only necessary when you might be drawing the same string at the same time with different animation states

function scribble()
{
    var _string    = argument[0];
    var _unique_id = (argument_count > 1)? string(argument[1]) : string(SCRIBBLE_DEFAULT_UNIQUE_ID);
    
    if (is_struct(_string) && (instanceof(_string) == "__scribble_class_element"))
    {
        __scribble_error("scribble() should not be used to access/draw text elements\nPlease instead call the .draw() method on a text element e.g. scribble(\"text\").draw(x, y);");
    }
    else
    {
        _string = string(_string);
    }
    
    var _weak = global.__scribble_ecache_dict[$ _string + ":" + _unique_id];
    if ((_weak == undefined) || !weak_ref_alive(_weak) || _weak.ref.__flushed)
    {
        return new __scribble_class_element(_string, _unique_id);
    }
    else
    {
        return _weak.ref;
    }
}