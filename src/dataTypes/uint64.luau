local bufferWriter = require(script.Parent.Parent.process.bufferWriter)
local types = require(script.Parent.Parent.types)

local function u64(value: number)
	local low = value % 2^32
	local high = math.floor(value / 2^32)

	bufferWriter.u64(low, high)
end

local uint64 = {
	write = u64,

	read = function(b: buffer, cursor: number)
		local low = buffer.readu32(b, cursor)
		local high = buffer.readu32(b, cursor + 4)

		return high * 2^32 + low, 8
	end,
}

return function(): types.dataTypeInterface<number>
	return uint64
end
