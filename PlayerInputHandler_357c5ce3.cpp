// PlayerInputHandler_357c5ce3.cpp
// Unreal Engine C++ class for handling player input

#include "PlayerInputHandler_357c5ce3.h"
#include "GameFramework/PlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputMappingContext.h"
#include "Engine/LocalPlayer.h"

UPlayerInputHandler_357c5ce3::UPlayerInputHandler_357c5ce3()
{
    PrimaryComponentTick.bCanEverTick = false;
}

void UPlayerInputHandler_357c5ce3::SetupInputComponent()
{
    Super::SetupInputComponent();

    APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
    if (!PlayerController)
    {
        return;
    }

    ULocalPlayer* LocalPlayer = PlayerController->GetLocalPlayer();
    if (LocalPlayer)
    {
        UEnhancedInputLocalPlayerSubsystem* InputSubsystem = 
            LocalPlayer->GetSubsystem<UEnhancedInputLocalPlayerSubsystem>();
        
        if (InputSubsystem && DefaultMappingContext)
        {
            FModifyContextOptions Options;
            Options.bIgnoreAllPhantomActions = true;
            InputSubsystem->AddMappingContext(DefaultMappingContext, Options);
        }
    }

    UEnhancedInputComponent* EnhancedInput = Cast<UEnhancedInputComponent>(InputComponent);
    if (EnhancedInput)
    {
        // Bind movement actions
        if (MoveAction)
        {
            EnhancedInput->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler_357c5ce3::HandleMove);
            EnhancedInput->BindAction(MoveAction, ETriggerEvent::Completed, this, &UPlayerInputHandler_357c5ce3::HandleMoveComplete);
        }

        // Bind look actions
        if (LookAction)
        {
            EnhancedInput->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler_357c5ce3::HandleLook);
            EnhancedInput->BindAction(LookAction, ETriggerEvent::Completed, this, &UPlayerInputHandler_357c5ce3::HandleLookComplete);
        }

        // Bind jump action
        if (JumpAction)
        {
            EnhancedInput->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputHandler_357c5ce3::HandleJumpStarted);
            EnhancedInput->BindAction(JumpAction, ETriggerEvent::Completed, this, &UPlayerInputHandler_357c5ce3::HandleJumpCompleted);
        }

        // Bind interact action
        if (InteractAction)
        {
            EnhancedInput->BindAction(InteractAction, ETriggerEvent::Started, this, &UPlayerInputHandler_357c5ce3::HandleInteract);
        }
    }
}

void UPlayerInputHandler_357c5ce3::HandleMove(const FInputActionValue& Value)
{
    FVector2D MovementVector = Value.Get<FVector2D>();
    
    OnMoveInput.Broadcast(MovementVector);
    
    // Process movement through the owning pawn
    APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
    if (PlayerController && PlayerController->GetPawn())
    {
        APawn* Pawn = PlayerController->GetPawn();
        Pawn->AddMovementInput(FVector::ForwardVector, MovementVector.Y);
        Pawn->AddMovementInput(FVector::RightVector, MovementVector.X);
    }
}

void UPlayerInputHandler_357c5ce3::HandleMoveComplete(const FInputActionValue& Value)
{
    OnMoveInputComplete.Broadcast();
}

void UPlayerInputHandler_357c5ce3::HandleLook(const FInputActionValue& Value)
{
    FVector2D LookAxisVector = Value.Get<FVector2D>();
    
    OnLookInput.Broadcast(LookAxisVector);
    
    // Process look through the owning controller
    APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
    if (PlayerController)
    {
        PlayerController->AddYawInput(LookAxisVector.X);
        PlayerController->AddPitchInput(LookAxisVector.Y);
    }
}

void UPlayerInputHandler_357c5ce3::HandleLookComplete(const FInputActionValue& Value)
{
    OnLookInputComplete.Broadcast();
}

void UPlayerInputHandler_357c5ce3::HandleJumpStarted(const FInputActionValue& Value)
{
    OnJumpInputStarted.Broadcast();
    
    APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
    if (PlayerController && PlayerController->GetPawn())
    {
        PlayerController->GetPawn()->Jump();
    }
}

void UPlayerInputHandler_357c5ce3::HandleJumpCompleted(const FInputActionValue& Value)
{
    OnJumpInputCompleted.Broadcast();
    
    APlayerController* PlayerController = Cast<APlayerController>(GetOwner());
    if (PlayerController && PlayerController->GetPawn())
    {
        PlayerController->GetPawn()->StopJumping();
    }
}

void UPlayerInputHandler_357c5ce3::HandleInteract(const FInputActionValue& Value)
{
    OnInteractInput.Broadcast();
    
    // Perform interaction logic here
    // This could include line traces, component checks, etc.
}

void UPlayerInputHandler_357c5ce3::SetInputMappingContext(UInputMappingContext* NewMappingContext)
{
    DefaultMappingContext = NewMappingContext;
}

UInputMappingContext* UPlayerInputHandler_357c5ce3::GetInputMappingContext() const
{
    return DefaultMappingContext;
}
