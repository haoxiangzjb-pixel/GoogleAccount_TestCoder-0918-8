// PlayerInputHandler_d4f33375.cpp
// Unreal Engine C++ Class for handling player input using Enhanced Input System

#include "CoreMinimal.h"
#include "Components/InputComponent.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Pawn.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputActionValue.h"
#include "PlayerInputHandler_d4f33375.h"

UPlayerInputHandler::UPlayerInputHandler()
{
	// Default initialization
	MoveAction = nullptr;
	LookAction = nullptr;
	JumpAction = nullptr;
	InteractAction = nullptr;
}

void UPlayerInputHandler::SetupInputComponent(APlayerController* PlayerController)
{
	if (!PlayerController || !PlayerController->GetPawn())
	{
		UE_LOG(LogTemp, Warning, TEXT("PlayerInputHandler: Invalid PlayerController or Pawn"));
		return;
	}

	UEnhancedInputLocalPlayerSubsystem* InputSubsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer());
	if (!InputSubsystem)
	{
		UE_LOG(LogTemp, Error, TEXT("PlayerInputHandler: Failed to get EnhancedInputLocalPlayerSubsystem"));
		return;
	}

	// Add mapping context with priority
	if (DefaultMappingContext)
	{
		InputSubsystem->AddMappingContext(DefaultMappingContext, 1);
	}

	UEnhancedInputComponent* EnhancedInput = Cast<UEnhancedInputComponent>(PlayerController->GetPawn()->InputComponent);
	if (!EnhancedInput)
	{
		UE_LOG(LogTemp, Error, TEXT("PlayerInputHandler: Pawn does not have EnhancedInputComponent"));
		return;
	}

	// Bind input actions
	if (MoveAction)
	{
		EnhancedInput->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler::HandleMove);
	}

	if (LookAction)
	{
		EnhancedInput->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler::HandleLook);
	}

	if (JumpAction)
	{
		EnhancedInput->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputHandler::HandleJump);
		EnhancedInput->BindAction(JumpAction, ETriggerEvent::Completed, this, &UPlayerInputHandler::HandleStopJumping);
	}

	if (InteractAction)
	{
		EnhancedInput->BindAction(InteractAction, ETriggerEvent::Started, this, &UPlayerInputHandler::HandleInteract);
	}

	UE_LOG(LogTemp, Log, TEXT("PlayerInputHandler: Input bindings successfully configured"));
}

void UPlayerInputHandler::HandleMove(const FInputActionValue& Value)
{
	FVector2D MovementVector = Value.Get<FVector2D>();

	OnMoveInput.Broadcast(MovementVector);

	APawn* ControlledPawn = GetOwner<APawn>();
	if (ControlledPawn && ControlledPawn->IsValidLowLevel())
	{
		FRotator Rotation = ControlledPawn->GetActorRotation();
		Rotation.Pitch = 0.0f;
		Rotation.Roll = 0.0f;

		const FVector ForwardDirection = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
		const FVector RightDirection = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);

		ControlledPawn->AddMovementInput(ForwardDirection, MovementVector.Y);
		ControlledPawn->AddMovementInput(RightDirection, MovementVector.X);
	}
}

void UPlayerInputHandler::HandleLook(const FInputActionValue& Value)
{
	FVector2D LookAxisVector = Value.Get<FVector2D>();

	OnLookInput.Broadcast(LookAxisVector);

	APawn* ControlledPawn = GetOwner<APawn>();
	APlayerController* PlayerController = ControlledPawn ? Cast<APlayerController>(ControlledPawn->GetController()) : nullptr;

	if (PlayerController)
	{
		PlayerController->AddYawInput(LookAxisVector.X);
		PlayerController->AddPitchInput(LookAxisVector.Y);
	}
}

void UPlayerInputHandler::HandleJump(const FInputActionValue& Value)
{
	OnJumpInput.Broadcast();

	APawn* ControlledPawn = GetOwner<APawn>();
	if (ControlledPawn && ControlledPawn->CanJump())
	{
		ControlledPawn->Jump();
	}
}

void UPlayerInputHandler::HandleStopJumping(const FInputActionValue& Value)
{
	OnStopJumpInput.Broadcast();

	APawn* ControlledPawn = GetOwner<APawn>();
	if (ControlledPawn)
	{
		ControlledPawn->StopJumping();
	}
}

void UPlayerInputHandler::HandleInteract(const FInputActionValue& Value)
{
	OnInteractInput.Broadcast();

	// Custom interaction logic can be implemented here
	UE_LOG(LogTemp, Log, TEXT("PlayerInputHandler: Interact action triggered"));
}

void UPlayerInputHandler::SetMappingContext(UInputMappingContext* NewMappingContext)
{
	DefaultMappingContext = NewMappingContext;
}

void UPlayerInputHandler::SetInputActions(UInputAction* InMoveAction, UInputAction* InLookAction, UInputAction* InJumpAction, UInputAction* InInteractAction)
{
	MoveAction = InMoveAction;
	LookAction = InLookAction;
	JumpAction = InJumpAction;
	InteractAction = InInteractAction;
}
