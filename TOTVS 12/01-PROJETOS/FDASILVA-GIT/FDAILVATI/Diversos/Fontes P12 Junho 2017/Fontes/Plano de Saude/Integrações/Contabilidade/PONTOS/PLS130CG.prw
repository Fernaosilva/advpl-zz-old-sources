
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLS130CG  ºAutor  ³Roger Cangianeli    º Data ³  20/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para mudanca no filtro do programa de gera-º±±
±±º          ³cao da SIP.                                                 º±±
±±º          ³                                                            º±±
±±º          ³ ATENCAO                                                    º±±
±±º          ³ Deve ser coerente com o ponto de entrada PLSCT05F.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Unimed's                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PLS130CG

local 	cSql

If PlsIntPad() == '0055'
	cSql	:= " ( BD6_YANOCT >='"+ cAnoIni +"' AND BD6_YMESCT >='"+ cMesIni +"' AND " 
	cSql	+= "   BD6_YANOCT <='"+ cAnoFim +"' AND BD6_YMESCT <='"+ cMesFim +"') " 
Else
	cSql	:= " ( (SUBSTRING(BD6_NUMLOT,1,4)>='"+ cAnoIni +"' AND SUBSTRING(BD6_NUMLOT,5,2)>='"+ cMesIni +"' AND " 
	cSql	+= " SUBSTRING(BD6_NUMLOT,1,4)<='"+ cAnoFim +"' AND SUBSTRING(BD6_NUMLOT,5,2)<='"+ cMesFim +"') " 
	cSql	+= " OR (BD6_ANOPAG>='"+ cAnoIni +"' AND BD6_MESPAG>='"+ cMesIni +"' AND "
	cSql	+= " BD6_ANOPAG<='"+ cAnoFim +"' AND BD6_MESPAG<='"+ cMesFim +"' AND BD6_NUMLOT=' ') ) "
EndIf
//cSql	:= ChangeQuery(cSql) - Removido, não pode ser utilizado. RC - 06/01/08		
return(cSql)