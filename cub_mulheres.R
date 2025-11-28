# Modelo mulheres

autoavfiltros_mulheres<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/autoavcub_ibe2_mulher.dta")

modelmcub_00<-GEM(Formula(autoav~0|0|0),family="cub",data=autoavfiltros_mulheres)
coef(modelmcub_00,digits=5) 
summary(modelmcub_00)
fitted(modelmcub_00)
makeplot(modelmcub_00)
cubvisual(modelmcub_00$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde Mulher")

# CUB(0,0) shelter

modelmcubshe_00<-GEM(Formula(autoav~0|0|0),family="cub",shelter=4,data=autoavfiltros_mulheres)
cubshevisual(modelmcubshe_00$ordinal, shelter=4, xlim=c(0,1),ylim=c(0,1),cex=0.5,main="Autoavaliação de Saúde Mulher", digits=4)
summary(modelmcubshe_00, digits=6)
coef(modelmcubshe_00)
fitted(modelmcubshe_00)
makeplot(modelmcubshe_00)


# CUB(p,q) 

modelmcub_04<-GEM(Formula(autoav~0|IDCp+IBE2p+IHAp+IEV6p|0),family="cub",data=autoavfiltros_mulheres)
coef(modelmcub_04,digits=5) 
summary(modelmcub_04)
fitted(modelmcub_04)
makeplot(modelmcub_04)
cubvisual(modelmcub_04$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelmcub_ge<-GEM(Formula(autoav~urb+idade+ln_rendpc+grauesc|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=autoavfiltros_mulheres)
coef(modelmcub_ge,digits=5) 
summary(modelmcub_ge)
fitted(modelmcub_ge)
makeplot(modelmcub_ge)
cubvisual(modelmcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")


# CUB(p,q) shelter

fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelmcubshe_44<-GEM(Formula(autoav~urb+idade+ln_rendpc+grauesc|IDCp+IBE2p+IHAp+IEV6p|urb+idade+ln_rendpc+grauesc),family="cub",shelter=4,data=autoavfiltros_mulheres)
coef(modelmcubshe_44,digits=5)
summary(modelmcubshe_44)
fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")
 

modelmcubshe_012<-GEM(Formula(autoav~0|IDCp+IBEp+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|urb+idade+ln_rendpc+grauesc),family="cub",shelter=4,data=autoavfiltros_mulheres)
coef(modelmcubshe_012,digits=5)
summary(modelmcubshe_ge)
fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelmcubshe_04<-GEM(Formula(autoav~0|IDCp+IBEp+IHAp+IEV6p|0),family="cub",shelter=4,data=autoavfiltros_mulheres)
coef(modelmcubshe_ge,digits=5)
summary(modelmcubshe_04)
fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

# CUB (4,12) com shelter 25 a 65 anos

cubmulheres_25a56<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/autoavcub_ibe2_mulher_etaria.dta")

modelmcubshe_25a65<-GEM(Formula(autoav~urb+idade+ln_rendpc+grauesc|IDCp+IBE2p+IHAp+IEV6p+urb+idade+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|urb+idade+ln_rendpc+grauesc),family="cub",shelter=4,data=cubmulheres_25a56)
coef(modelmcubshe_25a65,digits=5)
summary(modelmcubshe_25a65)
fitted(modelmcubshe_ge)
makeplot(modelmcubshe_ge)
cubshevisual(modelmcubshe_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")
