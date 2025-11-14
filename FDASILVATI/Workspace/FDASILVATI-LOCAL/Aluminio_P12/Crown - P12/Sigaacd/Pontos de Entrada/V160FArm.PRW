#INCLUDE "rwmake.ch" 
#INCLUDE "protheus.ch"
#INCLUDE "apvt100.ch"     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ¿±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  Fun‡…o    ³   V160FArm  ³ Autor ³ Alex Borges (MR)³ Data ³ 06/01/2014   ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Descri‡…o ³ Ponto de entrada na funcao ACDV060, para alertar a leitura   ³±±
±±³           ³ de mais de duas etiquetas                                    ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Uso		 ³ ACD   Rotina ACD060   Chamado 283860                    		 ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		         ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Analista ³  Data    ³Chamado³ Manutencao Efetuada                        ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Alex B.  ³ 15/04/16 ³344948 ³ Projeto A017/15. Apresentar a rua ao ler   ³±±
±±³          ³          ³       ³ as etiquetas                               ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±¿±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß¿±±
/*/


User Function V160FARM  

Static aQtetq    := {}    // Array para receber as etiquetas lida
Local nQtdProc   := GETMV("CE_NQTDPAL")     // Parametro que armazena a quantidade de pallets por endereço
Local lZeraArray := .F.
Local cProduto   := "" 

If Len(Alltrim(cProd)) == 8 .OR. Len(Alltrim(cProd)) == 6
		// Verifica se a etiqueta ja foi endereçada para zerar a variavel de controle
		For x:=1 To Len(aQtetq)
			cLocali := Posicione("CB0",1,xFilial("CB0")+aQtetq[X][1],"CB0_LOCALI")
			If !Empty(cLocali)
				lZeraArray := .T.
			EndIf
		Next
   		// Zera o Array
   		If lZeraArray
   			aQtetq  := {}
   		EndIf
		
		If  Len(aQtetq) < nQtdProc
		   For x:=1 To Len(aQtetq)
				// Verifica se foi apontada a mesma Etiqueta
				If aQtetq[x][1] = cProd
					Return("") 
				EndIf
				// Codigo Produto
				cProduto := Posicione("CB0",1,xFilial("CB0")+cProd,"CB0_CODPRO")
				//Caso for produtos diferentes não deixa continuar a leitura da etiqueta
				If cProduto <> aQtetq[x][2]
					VTALERT("Produto Diferente da anterior, favor informar o endereço")
		   			//Arrays do fonte padrão, sempre deleta a ultima posição
		   			aDel(@aDist,len(@aDist))
   					ASize(@aDist,Len(@aDist)-1)
		   			aDel(@aHisEti,len(@aHisEti))
		   			ASize(@aHisEti,Len(@aHisEti)-1)
   					Return("")	
				EndIf
			Next
			cProduto := Posicione("CB0",1,xFilial("CB0")+cProd,"CB0_CODPRO")
			//Adiciona a etiqueta e o produto num array de controle.
			aadd(aQtetq,{cProd,cProduto} )
			
			// Alex Borges  - 15/04/16 - Chamado 344948
			//Quando ler as etiquetas irá mostrar as ruas que o operador poderá endereçar. 
			If Len(aQtetq) = nQtdProc
				VtClearBuffer()
				u_RuaEtiq()		
			EndIf
			
		Else   			
   			VTALERT("Foram lidas duas etiquetas, favor endereça-las em seguida")
   			//Arrays do fonte padrão, sempre deleta a ultima posição
   			aDel(@aDist,len(@aDist))
   			ASize(@aDist,Len(@aDist)-1)
   			aDel(@aHisEti,len(@aHisEti))
   			ASize(@aHisEti,Len(@aHisEti)-1)
   			Return("")
		EndIf 
Endif  			  
 

Return (.F.) 