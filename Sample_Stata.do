sysuse census.dta
describe
summarize marriage divorce 
codebook pop
histogram pop, bins(10)
swilk pop
correlate
correlate divorce marriage
twoway scatter marriage divorce
twoway scatter marriage divorce, ms(none) mlab(state2) mlabpos(0)
twoway scatter marriage divorce if marriage>75000, ms(none) mlab(state2)mlabpos(0)
graph export "marriages vs divorces.png", replace
keep state2 pop pop18p pop65p
correlate
ttest pop18p==pop65p