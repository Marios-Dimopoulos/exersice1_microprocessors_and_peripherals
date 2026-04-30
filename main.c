#include <stdio.h>

extern int hash_calculation(char *ptr);
extern int clearance_level_calculation(int hash_result);
extern int final_pin_calculation(int clearance_level);
extern int bonus_function(char *ptr);

int main() {
    char pin[] = "Ab0";
		int hash_result;
		int clearance_level;
		int final_pin;
		int checksum;
		
    hash_result = hash_calculation(pin);
    printf("The original string was: %s\n", pin);
    printf("The calculated Hash is: %d\n", hash_result);
		fflush(stdout);
	
		clearance_level = clearance_level_calculation(hash_result);
		printf("The calculated clearance level is: %d\n", clearance_level);
		fflush(stdout);
	
		final_pin = final_pin_calculation(clearance_level);
		printf("The final pin is: %d\n", final_pin);
		fflush(stdout);
	
		checksum = bonus_function(pin);
		printf("The checksum of the that the bonus function returns is: %d\n", checksum);
		fflush(stdout);
	
		while (1) {
		}
    
    return 0;
}