
#include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#Include "FileIO.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ RImp980 ³ Autor ³ Michele F Tatagiba     ³ Data ³ 30.05.01 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Emissao fisica do relatorio...                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RImp980()            

LOCAL oPrn
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe mensagem informativa...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PlsImpG("NEWPRINT","Solicitacao Reembolso")
/* {Inicializa a Pagina de Impressao} */
PlsImpG("BEGIN")
/* {Inicializa as Fontes que serao usadas no Relatorio} */
nFontCab := PlsImpG("FONT","Times New Romam",12)
nFontIte := PlsImpG("FONT","Times New Romam",08)

   PlsImpG("LINE",01,1,01,80,oPrn)
   nLi++
   PlsImpG("SAY",nLi,30,cEmpresa,nFontCab,80,1,1,2)
   nLi++   
   PlsImpG("LINE",nLi,1,nLi,80,oPrn)

/* {Finalina Pagina de Impressao} */
PlsImpG("END")  
/* {Finalina o Relatorio} */
PlsImpG("ENDPRINT")


/*/MilImpG("LINE",Lin,1,Lin,80,oPrn)
lin++
MilImpG("SAY",Lin,01,SM0->M0_NOMECOM,nFontIte,80,1,1,2)
MilImpG("SAY",Lin,35,"Pre-Fechamento da Ordem de Servico",nFontCab,80,1,1,2)
MilImpG("SAY",Lin,74,DtoC(dDataBase),nFontIte,80,1,1,2)
lin++
MilImpG("SAY",Lin,01,"Nro da OS: " + VO1->VO1_NUMOSV,nFontIte,80,1,1,2)
MilImpG("SAY",Lin,64,"Pagina: " + StrZero(Pag,3),nFontIte,80,1,1,2)
lin++
MilImpG("LINE",Lin,1,Lin,32,oPrn)
MilImpG("SAY",Lin,33,"*** CLIENTE ***",nFontIte,80,1,1,2)
MilImpG("LINE",Lin,49,Lin,80,oPrn)
lin++
MilImpG("SAY",Lin,01,"Codigo..: " + SA1->A1_COD,nFontIte,80,1,1,2)
MilImpG("SAY",Lin,20,"Nome....: " + SA1->A1_NOME,nFontIte,80,1,1,2)
lin++
MilImpG("SAY",Lin,01,"Endereco: " + SA1->A1_END,nFontIte,80,1,1,2)
MilImpG("SAY",Lin,45,"Cidade: "   + SA1->A1_MUN,nFontIte,80,1,1,2)
MilImpG("SAY",Lin,74,"UF: "       + SA1->A1_EST,nFontIte,80,1,1,2)/*/


Return
