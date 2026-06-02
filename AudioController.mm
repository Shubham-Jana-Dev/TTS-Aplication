//
//  AudioController.mm
//  
//
//  Created by Shubham Jana on 02/06/26.
//

// AudioController.mm
#import <AVFoundation/AVFoundation.h>
#include <iostream>

class TTSController {
private:
    AVSpeechSynthesizer* synthesizer;
    bool isPaused;

public:
    TTSController() {
        synthesizer = [[AVSpeechSynthesizer alloc] init];
        isPaused = false;
    }

    void handlePlayPause(const std::string& text) {
        if ([synthesizer isSpeaking]) {
            if (isPaused) {
                [synthesizer continueSpeaking];
                isPaused = false;
                std::cout << "Resumed..." << std::endl;
            } else {
                // Pauses instantly at the next word boundary
                [synthesizer pauseSpeakingAtBoundary:AVSpeechBoundaryImmediate];
                isPaused = true;
                std::cout << "Paused..." << std::endl;
            }
        } else {
            // Start speaking from scratch
            NSString* nsText = [NSString stringWithUTF8String:text.c_str()];
            AVSpeechUtterance* utterance = [AVSpeechUtterance speechUtteranceWithString:nsText];
            utterance.voice = [AVSpeechSynthesisVoice voiceWithLanguage:@"en-US"];
            
            [synthesizer speakUtterance:utterance];
            isPaused = false;
            std::cout << "Speaking..." << std::endl;
        }
    }
};       
