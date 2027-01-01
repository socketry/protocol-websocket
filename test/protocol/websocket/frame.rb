# frozen_string_literal: true

# Released under the MIT License.
# Copyright, 2023-2026, by Samuel Williams.
# Copyright, 2025, by Taleh Zaliyev.
# Copyright, 2026, by William T. Nelson.

require "protocol/websocket/frame"
require "open3"
require "rbconfig"

describe Protocol::WebSocket::Frame do
	let(:frame) {subject.new}
	
	with "mask: true" do
		it "can generate a mask when only protocol-websocket is loaded" do
			# Run in a new process, as this one may already have loaded `securerandom`. It gets the same load path, but doesn't load anything else:
			script = 'require "protocol/websocket"; print "mask=#{Protocol::WebSocket::TextFrame.new(true, mask: true).mask.bytesize}"'
			load_path = $LOAD_PATH.flat_map{|path| ["-I", path]}
			output, status = Open3.capture2e(RbConfig.ruby, *load_path, "-e", script)
			
			expect(status).to be(:success?)
			expect(output).to be =~ /^mask=4\z/
		end
	end
	
	with "#pack" do
		it "rejects excessively large frames" do
			data = String.new
			expect(data).to receive(:bytesize).and_return(2**64)
			
			expect do
				frame.pack(data)
			end.to raise_exception(Protocol::WebSocket::ProtocolError, message: be =~ /bigger than allowed/)
		end
	end
	
	with "#apply" do
		let(:connection) {Protocol::WebSocket::Connection.new(nil)}
		
		it "can apply itself to a connection" do
			expect(connection).to receive(:receive_frame).with(frame).and_return(nil)
			frame.apply(connection)
		end
	end
	
end
