test_that("trans_longer works", {
  expect_equal(as.data.frame(trans_longer(matmor_ori)),
               as.data.frame(matmor))
})
