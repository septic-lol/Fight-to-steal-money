local _A,_B,_C,_E = string.char, game, loadstring, task

local function _S(t)
	local r = ""
	for i = 1, #t do
		r = r .. _A(t[i])
	end
	return r
end

-- load bleklib correctly
local _L = _C(
	_B:HttpGet(
		_S({
			104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,
			117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,
			108,97,100,101,114,105,116,101,47,98,108,101,107,108,105,98,
			47,109,97,105,110,47,108,105,98,114,97,114,121,46,108,117,97
		})
	)
)()

local _R = _B:GetService(_S({82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101}))

local _W = _L:Create({
	Name = _S({109,97,100,101,32,98,121,32,98,120,105,108,108,101,101}),
	StartupSound = {
		Toggle = false,
		SoundID = _S({114,98,120,97,115,115,101,116,105,100,58,47,47,54,57,53,56,55,50,55,50,52,51}),
		TimePosition = 1
	}
})

local _M = _W:Tab(_S({77,97,105,110}))
local _X = _W:Tab(_S({77,105,115,99}))

_X:Button(_S({68,101,115,116,114,111,121,32,71,85,73}), function()
	_W:Exit()
end)

_M:Label(_S({103,103,47,85,99,98,68,82,120,51,57,99,66}))

-- MONEY FARM
local _MF = false
_M:Toggle(_S({77,111,110,101,121,32,70,97,114,109}), function(v)
	_MF = v
	if v then
		_E.spawn(function()
			while _MF do
				local r = _R.Event:FindFirstChild(_S({87,105,110,71,97,105,110}))
				if r then
					r:FireServer(50000000000)
				end
				_E.wait(0.02)
			end
		end)
	end
end)

-- REBIRTH FARM
local _RF = false
_M:Toggle(_S({82,101,98,105,114,116,104,32,70,97,114,109}), function(v)
	_RF = v
	if v then
		_E.spawn(function()
			while _RF do
				local r = _R.Event:FindFirstChild(_S({72,101,97,108,116,104,65,100,100}))
				if r then
					r:FireServer(1)
				end
				_E.wait(0.02)
			end
		end)
	end
end)
