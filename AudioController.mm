#import <AVFoundation/AVFoundation.h>
#include <iostream>

class LocalTTSController {
private:
    AVSpeechSynthesizer* synthesizer;

public:
    LocalTTSController() {
        synthesizer = [[AVSpeechSynthesizer alloc] init];
    }

    void speakWithSiri(const std::string& text) {
        NSString* nsText = [NSString stringWithUTF8String:text.c_str()];
        AVSpeechUtterance* utterance = [AVSpeechUtterance speechUtteranceWithString:nsText];
        
        // --- THE GOLDEN TICKET ---
        // Since this runs in an App Bundle, macOS allows access to the premium Siri voice!
        // We look for any available premium voice on the system.
        AVSpeechSynthesisVoice* siriVoice = [AVSpeechSynthesisVoice voiceWithIdentifier:@" "];
        
        if (siriVoice == nil) {
            // Fallback to standard Samantha if Siri premium path varies
            siriVoice = [AVSpeechSynthesisVoice voiceWithIdentifier:@" "];
        }
        
        utterance.voice = siriVoice;
        utterance.rate = 0.50; // Perfect human speed inside an app bundle
        
        [synthesizer speakUtterance:utterance];
    }
};
int main() {
    TTSController tts;

    std::cout << "--- Starting local M1 Mac TTS Engine ---" << std::endl;

    std::string sampleText = "Hello Shubham! We have updated the voice profiles using your system identifiers. How does this cadence sound to you?";
    tts.handlePlayPause(sampleText);

    // Keep the audio thread alive for 6 seconds to let it speak completely
    struct timespec delay;
    delay.tv_sec = 10;
    delay.tv_nsec = 0;
    nanosleep(&delay, NULL);

    std::cout << "Done speaking!" << std::endl;
    return 0;
}
