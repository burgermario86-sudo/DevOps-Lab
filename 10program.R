# t-Test in R

# --------------------------
# One Sample t-Test
# --------------------------

data(iris)

one_test <- t.test(iris$Sepal.Length,
                   mu = 5)

print("One Sample t-Test:")
print(one_test)



# --------------------------
# Two Sample t-Test
# --------------------------

group1 <- iris$Sepal.Length[iris$Species=="setosa"]

group2 <- iris$Sepal.Length[iris$Species=="versicolor"]

two_test <- t.test(group1, group2)

print("Two Sample t-Test:")
print(two_test)



# --------------------------
# Paired t-Test
# --------------------------

before <- c(120,125,130,118,122)

after <- c(128,130,135,125,129)

paired_test <- t.test(before,
                      after,
                      paired=TRUE)

print("Paired t-Test:")
print(paired_test)
