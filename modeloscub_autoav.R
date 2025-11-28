# Diretório 

getwd("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Modelos de Misturas Finitas/CUBR")

setwd("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Modelos de Misturas Finitas/CUBR")


# Instalar pacotes

install.packages("haven")
install.packages("Rcpp")
install.packages("rlang")
install.packages("CUB")

# Librarys

library(Matrix)
library(haven)
library(CUB)

# Importando dados do Stata

pespns2013_autoavfiltros<-read_dta("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Dados_PNS/pespns2013_autoavfiltros.dta")

# Carregando a base

load("C:/Users/auber/Desktop/PPGDE/Artigos/Artigo PNS/Modelos de Misturas Finitas/CUBR/pns2013_autoavfiltros.RData")

as.data.frame(pespns2013_autoavfiltros)

# CUB(0,0) autoav

modelcub_00<-GEM(Formula(autoav~0|0|0),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_00,digits=5)
summary(modelcub_00)
fitted(modelcub_00)
makeplot(modelcub_00)
cubvisual(modelcub_00$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

# CUB(0,0) shelter  autoav

modelcubshe_00<-GEM(Formula(autoav~0|0|0),family="cub",shelter=4,data=pespns2013_autoavfiltros)
cubshevisual(modelcubshe_00$ordinal, shelter=4, xlim=c(0,1),ylim=c(0,1),cex=0.5,main="Autoavaliação de Saúde")
summary(modelcubshe_00, digits=6)
coef(modelcubshe_00)
fitted(modelcubshe_00)
makeplot(modelcubshe_00)

# CUB(p,q) autoav

modelcub_04<-GEM(Formula(autoav~0|IDCp+IBEp+IHAp+IEV6p|0),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_04,digits=5) 
summary(modelcub_04)
fitted(modelcub_04)
makeplot(modelcub_04)
cubvisual(modelcub_04$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelcub_541<-GEM(Formula(autoav~idade+grauesc+ln_rendpc+branco+plano|IDCp+IBEp+IHAp+IEV6p|sexo),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_541,digits=5) 
summary(modelcub_541)
fitted(modelcub_541)
makeplot(modelcub_541)
cubvisual(modelcub_541$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelcub_14<-GEM(Formula(autoav~grauesc|IDCp+IBEp+IHAp+IEV6p|0),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_14,digits=5) 
summary(modelcub_14)
fitted(modelcub_14)
makeplot(modelcub_14)
cubvisual(modelcub_14$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")

modelcub_018<-GEM(Formula(autoav~0|IDCp+IBEp+IHAp+IEV6p+urb+idade+sexo+branco+plano+imc+cintura+pressao_d+ln_rendpc+grauesc+SU+NE+NO+CO|0),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_018,digits=5) 
summary(modelcub_018)
fitted(modelcub_018)
makeplot(modelcub_018)
cubvisual(modelcub_018$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")


modelcub_ge<-GEM(Formula(autoav~urb+idade+branco+plano+ln_rendpc+grauesc|IDCp+IBEp+IHAp+IEV6p+urb+idade+branco+plano+imc+cintura+pressao_d+ln_rendpc+grauesc|0),family="cub",data=pespns2013_autoavfiltros)
coef(modelcub_ge,digits=5) 
summary(modelcub_ge)
fitted(modelcub_ge)
makeplot(modelcub_ge)
cubvisual(modelcub_ge$ordinal,xlim=c(0,1),ylim=c(0,1),cex=0.8,main="Autoavaliação de Saúde")








