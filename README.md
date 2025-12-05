
# yelling <img src="yelling.png" align="right" height="139" />

<!-- badges: start -->

<!-- badges: end -->

The `yelling` package provides a simple function to play an audio alert
when your long-running R code finishes execution.

## Installation

You can install the development version of `yelling` from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("username/yelling")
```

## Examples

Use `yell_when_done()` to wrap any long-running code:

``` r
library(yelling)

# Wrap your long-running model or computation
result <- yell_when_done({
  # Your time-consuming code here
  Sys.sleep(5)  # Just for demonstration
  runif(10)  # Return some values
})

# You'll hear the famous scream when this completes!
```

### Real-world use cases

Perfect for:

- Training machine learning models
- Running simulations
- Processing large datasets
- Any long-running computation where you want an audio alert upon
  completion

``` r
# Example with a model
model <- yell_when_done({
  train_huge_model(data)
})
```

## About the sound

The package uses a famous scream sound effect that’s been used in many
movies. This distinctive scream will definitely let you know when your
code has finished running!

## Custom sounds

You can also provide your own sound file:

``` r
yell_when_done({
  # Your code here
}, sound_file = "path/to/your/sound.wav")
```
