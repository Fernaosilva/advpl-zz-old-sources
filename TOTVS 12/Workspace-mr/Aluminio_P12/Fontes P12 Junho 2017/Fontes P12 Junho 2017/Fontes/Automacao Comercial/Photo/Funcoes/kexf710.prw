#include "rwmake.ch"        // incluido por el asistente de conversión del AP5 IDE en 11/07/01

Function KEXF710()        // incluido por el asistente de conversión del AP5 IDE en 11/07/01
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A rotina de Transf. Internos Mod.2 MATA241 so e utilizada nos paises    ³
//³ diferente de Brasil no peojeto da Kodak                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaración de variables utilizadas en el programa a través de la función    ³
//³ SetPrvt, va a crear sólo las variables definidas por el usuario,    ³
//³ identificando las variables públicas del sistema utilizadas en el código ³
//³ Incluido por el asistente de conversión del AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("_LAGLUTINA,AHEADER,")


/*
Este rdmake ‚ utilizado para atualizar as variaveis na rotina de codigo de barras
ref ao mata241.prx
As Variaveis PRIVATE que voce tem acesso sƒo:
aHeader      -> Cabe‡alho da coluna
_oB          -> "Objeto TBrowser"
_nAt         -> "Numero" com Registro no Browser
_lAglutina   ->  "Logica" aglutina os registros TRUE/FALSE

ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Elemento [01]- Titulo do campo                                              ³
³ Elemento [02]- Nome do campo, se este existir no SX2,os outros elementos que³
³                estiverem com NIL,serÆo atualizados com excessÆo do  element-³
³                to[11]                                                       ³
³ Elemento [03]- Mascara do Campo                                             ³
³ Elemento [04]- Tamanho do campo                                             ³
³ Elemento [05]- Decimais do campo                                            ³
³ Elemento [06]- String p/ clausula VALID                                     ³
³ Elemento [07]- Tipo do Usado  "S"                                           ³
³ Elemento [08]- Tipo do Campo "C,N,D"                                        ³
³ Elemento [09]- Alias das tabelas ref ao elemento[2]                         ³
³ Elemento [10]- Obrigatorio ("S"/"N")                                        ³
³ Elemento [11]- String contendo Numero da proxima coluna para o foco ou "F"  ³
³                indicando o fim                                              ³
³ Elemento [12]- Paramentros para Aglutinar ("K"-Campo Chave "A"-Adiciona o   ³
³                Valor "S"-Subtrair o Valor)                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
_lAglutina := .t.
aHeader   :={{;            
             NIL,;                    //1
             "B1_CODBAR",;            //2
             NIL,;                    //3
             NIL,;                    //4
             NIL,;                    //5
             "A241VALIDCB()",;        //6
             NIL,;                    //7
             NIL,;                    //8
             "SB1",;                  //9
             "S",;                    //10
				 "2",;                    //11
				 "K";                     //12				 
				},;
				{;            
             NIL,;                    //1
             "D3_OP",;                //2
             NIL,;                    //3
             NIL,;                    //4
             NIL,;                    //5
             "A241VALIDCB()",;        //6
             NIL,;                    //7
             NIL,;                    //8
             "SD3",;                  //9
             "N",;                    //10
				 "F",;                    //11
				 "K";                     //12				 
				},; 
            {;        
             NIL,;                         //1
             "D3_COD",;                    //2
             NIL,;                         //3
             NIL,;                         //4
             NIL,;                         //5
             "A241VALIDCB()",;             //6
             NIL,;                         //7
             NIL,;                         //8
             "SD3",;                       //9
 			    "S",;                         //10
				 "5",;                         //11				 
				 " ";                          //12
			   },;
            {;        
             NIL,;        //1
             "B1_DESC",;  //2
             NIL,;        //3 
             NIL,;        //4
             NIL,;        //5
             "A241VALIDCB()",;        //6
             NIL,;        //7
             NIL,;        //8
             "SB1",;      //9 
             "N",;        //10 
				 NIL,;        //11				 	
				 NIL;         //12			 
				},; 
            {;        
             NIL,;        //1
             "D3_QUANT",; //2
             NIL,;        //3
             NIL,;        //4
             NIL,;        //5
             "A241VALIDCB()",;        //6
             NIL,;        //7
             NIL,;        //8
             "SD3",;      //9
             "S",;        //10 
				 " ",;        //11
				 "A";         //12				 				 
			  }}
Return
