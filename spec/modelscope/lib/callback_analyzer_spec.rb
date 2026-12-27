# frozen_string_literal: true

RSpec.describe CallbackHell::Analyzers::CallbackAnalyzer do
  describe ".rails_paths" do
    it "looks the Rails gems up once for all callbacks" do
      described_class.instance_variable_set(:@rails_paths, nil)
      allow(Gem::Specification).to receive(:find_by_name).and_call_original

      2.times { CallbackHell::Collector.new([Foo], kind: :callbacks, mode: :full).collect }

      described_class::RAILS_GEMS.each do |name|
        expect(Gem::Specification).to have_received(:find_by_name).with(name).once
      end
    end
  end
end
