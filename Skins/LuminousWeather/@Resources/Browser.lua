local play=true
local index = 32
local conditions = {}
function Initialize()
    index=math.floor(tonumber(SKIN:GetVariable('IconIndex')) or 32)%48
    for line in io.lines(SKIN:GetVariable('@') .. 'WeatherComIcons.txt') do
        local code,label,period=line:match('^%s*(%d+)%s*:%s*(.-)%s*:%s*(.-)%s*$')
        if code then
            if period=='Day' or period=='Night' then label=label .. ' (' .. period .. ')' end
            conditions[tonumber(code)]=label
        end
    end
end
function RefreshSource()
    SKIN:Bang('!SetVariable','IconIndex',tostring(index))
    SKIN:Bang('!SetVariable','IconCondition',conditions[index] or 'Not Available')
    SKIN:Bang('!SetVariable','IconCode',string.format('%02d',index))
    SKIN:Bang('!SetVariable','Format',play and 'WebP' or 'PNG')
    if play then
        SKIN:Bang('!HideMeter','Still')
        SKIN:Bang('!ShowMeter','Motion')
        SKIN:Bang('!UpdateMeasure','Animate')
        SKIN:Bang('!CommandMeasure','Animate','Start')
    else
        SKIN:Bang('!CommandMeasure','Animate','End')
        SKIN:Bang('!HideMeter','Motion')
        SKIN:Bang('!ShowMeter','Still')
    end
    SKIN:Bang('!UpdateMeterGroup','BrowserUI')
    SKIN:Bang('!Redraw')
end
function Step(amount)
    index=(index+math.floor(tonumber(amount) or 0))%48
    RefreshSource()
end

function Toggle()
    play=not play
    RefreshSource()
end
