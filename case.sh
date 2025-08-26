#!/bin/bash

read -p "Enter the country name: " country

echo -n "The official language of $country is "

case $country in 
	India)
		echo "Hindi"
		;;
	Lithuania)
		echo "Lithuanian"
		;;
	Romania | Moldova)
		echo "Romanian"
		;;
	Italy | "San Marino" | Switzerland | "Vatican City")
		echo "Italian"
		;;
	France)
		echo "French"
		;;
	Spain | Argentina | Uruguay | Paraguay | Colombia | Peru | Chile | Venezuala)
		echo "Spanish"
		;;
	Portugal | Brazil)
		echo "Portuguese"
		;;
	"United States" | "United Kingdom" | Australia | "New Zealand")
		echo "English"
		;;
	China | Mongolia)
		echo "Mandarin"
		;;
	Russia)
		echo "Russian"
		;;
	*)
		echo "unknown"
		;;
esac

