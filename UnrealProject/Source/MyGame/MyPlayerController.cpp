// MyPlayerController.cpp
#include "MyPlayerController.h"
#include "Engine/World.h"

AMyPlayerController::AMyPlayerController()
{
    // Enable ticking for this controller
    PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &AMyPlayerController::Fire);
    }
}

void AMyPlayerController::Jump()
{
    // Add jump logic here
    GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Blue, TEXT("Jump button pressed!"));
}

void AMyPlayerController::Fire()
{
    // Add fire logic here
    GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Red, TEXT("Fire button pressed!"));
}

void AMyPlayerController::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Add custom tick logic here if needed
}