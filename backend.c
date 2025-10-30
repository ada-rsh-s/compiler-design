#include <stdio.h>
#include <string.h>

int main()
{
    char icod[10][30], str[20], opr[10];
    int i = 0;
    printf("\nEnter the set of intermediate code (terminated by exit)\n");
    while (i < 9)
    {
        scanf("%s", &icod[i]);
        if (strcmp(icod, "exit") == 0)
            break;
        i++;
    }

    printf("\nTarget Code\n");
    printf("-------------\n");

    i = 0;
    while (strcmp(icod[i], "exit") != 0)
    {
        strcpy(str, icod[i]);
        switch (str[3])
        {
        case '+':
            strcpy(opr, "ADD");
            break;
        case '-':
            strcpy(opr, "SUB");
            break;
        case '*':
            strcpy(opr, "MUL");
            break;
        case '/':
            strcpy(opr, "DIV");
            break;
        default:
            printf("INVALID OPERATOR\n");
            break;
        }

        printf("MOV");
        printf("%s %s,R%d",opr,);
        printf("MOV");

    }

    return 0;
}

// #include <stdio.h>
// #include <string.h>

// int main()
// {
//     char icod[10][30], str[20], opr[10];
//     int i = 0;
//     printf("\nEnter the set of intermediate code (terminated by exit)\n");
//     while (i < 9)
//     {
//         scanf("%s", icod[i]);
//         if (strcmp(icod[i], "exit") == 0)
//             break;
//         i++;
//     }

//     printf("\nTarget Code\n");
//     printf("-------------\n");
//     i = 0;
//     while (strcmp(icod[i], "exit") != 0)
//     {
//         strcpy(str, icod[i]);
//         switch (str[3])
//         {
//         case '+':
//             strcpy(opr, "ADD");
//             break;
//         case '-':
//             strcpy(opr, "SUB");
//             break;
//         case '*':
//             strcpy(opr, "MUL");
//             break;
//         case '/':
//             strcpy(opr, "DIV");
//             break;
//         default:
//             printf("INVALID OPERATOR\n");
//             break;
//         }
//         printf("MOV %c,R%d\n", str[2], i);
//         printf("%s %c,R%d\n", opr, str[4], i);
//         printf("MOV R%d,%c\n", i++, str[0]);
//     }
//         return 0;
// }