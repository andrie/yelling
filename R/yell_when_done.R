#' Play a scream sound when code execution finishes
#'
#' This function wraps around any R expression and plays a classic scream sound
#' effect when the expression finishes executing. This is useful for long-running
#' operations like model training, where you might want to step away from your
#' computer and be notified when the task completes.
#'
#' @param expr An R expression to evaluate
#' @param sound_file Character string specifying the sound file to play.
#'   If NULL (default), the package's built-in famous scream sound effect is used.
#'
#' @return The value returned by the evaluated expression.
#'
#' @examples
#' \dontrun{
#' # Play a sound after a long computation
#' yell_when_done({
#'   Sys.sleep(5)  # Simulate a long computation
#'   return("Operation complete!")
#' })
#'
#' # Use with model training
#' model <- yell_when_done({
#'   # Train your model here
#'   lm(mpg ~ wt + hp, data = mtcars)
#' })
#' }
#'
#' @export
yell_when_done <- function(expr, sound_file = NULL) {
  # Store start time
  start_time <- Sys.time()

  # Evaluate the expression
  result <- eval(substitute(expr), envir = parent.frame())

  # Calculate execution time
  exec_time <- Sys.time() - start_time

  # Play the scream sound
  play_scream(sound_file)

  # Print execution time
  message(sprintf("Execution completed in %.2f seconds", as.numeric(exec_time)))

  # Return the result of the expression
  return(result)
}

#' Play the scream sound
#'
#' Internal function to play the scream sound
#'
#' @param sound_file Path to a sound file. If NULL, uses the package's default.
#'
#' @keywords internal
play_scream <- function(sound_file = NULL) {
  # If no sound file is provided, use the package's built-in scream sound effect
  if (is.null(sound_file)) {
    pkg_sound_file <- system.file("extdata", "scream.wav",
                                  package = "yelling")

    # If the package sound file doesn't exist (it might not during development),
    # create a simple beep sound
    if (pkg_sound_file == "") {
      message("Default sound file not found. Using a generated sound instead.")
      try({
        # Try to use tuneR if available
        if (requireNamespace("tuneR", quietly = TRUE)) {
          # Create a simple beep sound
          samplerate <- 44100
          duration <- 0.5  # seconds
          frequency <- 880  # Hz, A5
          wave <- tuneR::sine(frequency = frequency,
                            duration = duration * samplerate,
                            samplerate = samplerate)

          # Play the sound
          tuneR::play(wave)
        } else if (requireNamespace("audio", quietly = TRUE)) {
          # Alternative using audio package
          samplerate <- 44100
          duration <- 0.5  # seconds
          frequency <- 880  # Hz, A5
          t <- seq(0, duration, 1/samplerate)
          wave <- sin(2 * pi * frequency * t)
          audio::play(wave, samplerate)
        } else {
          message("Neither 'tuneR' nor 'audio' packages are available. No sound played.")
        }
      }, silent = TRUE)
    } else {
      # Play the package's sound file
      try({
        if (requireNamespace("tuneR", quietly = TRUE)) {
          sound <- tuneR::readWave(pkg_sound_file)
          tuneR::play(sound)
        } else if (requireNamespace("audio", quietly = TRUE)) {
          # Try with audio package as fallback
          sound <- audio::load.wave(pkg_sound_file)
          audio::play(sound)
        } else {
          message("Neither 'tuneR' nor 'audio' packages are available. No sound played.")
        }
      }, silent = TRUE)
    }
  } else {
    # Play the user-provided sound file
    try({
      if (requireNamespace("tuneR", quietly = TRUE)) {
        sound <- tuneR::readWave(sound_file)
        tuneR::play(sound)
      } else if (requireNamespace("audio", quietly = TRUE)) {
        # Try with audio package as fallback
        sound <- audio::load.wave(sound_file)
        audio::play(sound)
      } else {
        message("Neither 'tuneR' nor 'audio' packages are available. No sound played.")
      }
    }, silent = TRUE)
  }
}