#!/bin/bash

while true;do

echo "=========MENÚ========="
echo "1.Crear un usuario"
echo "2.Eliminar usuario"
echo "3.Crear grupo"
echo "4.Eliminar grupo"
echo "5.Agregar un usuario a un grupo"
echo "6.Agregar contraseña de un usuario"
echo "7.Mostrar usuarios del sistema"
echo "8.Mostrar grupos del sistema"
echo "9.Salir"

read -p "Selecciona una opcion:" opcion

case $opcion in

1)      echo "ingrese nombre de usuario:"
	read Usuario
	sudo useradd -m $Usuario
	echo "Usuario creado"

;;


2) 	echo "Usuario a eliminar"
	read Usuario
	sudo userdel -r $Usuario
	echo "Usuario borrado"
;;

3)	echo "Nombre del grupo"
	read grupo
	sudo groupadd $grupo
	echo "Grupo creado"

;;

4) 	echo "Que grupo desea eliminar"
	read grupo
	sudo groupdel $grupo
	echo "Grupo eliminado"
;;

5) 	read-p "Que usuario desea agregar"
	sudo usermod a-G $grupo
	echo "Usuario agregado"
;;

6)	echo "A que usuario cambiar contraseña"
	read Usuario
	sudopasswd $Usuario
	echo "Contraseña cambiada"
;;

7) echo "Usuarios:"
	cat /etc/passwd	
;;

8) echo "Grupos:"
	getent group

;;

9)
  echo "Saliendo del sistema"
	exit 0
;;

*)echo "Opcion no valida elige entre [1-9]"

esac
done




