class Solution {
public:
    int minMovesToSeat(vector<int>& seats, vector<int>& students) {
        sort(seats.begin(), seats.end());
        sort(students.begin(), students.end());

        int out = 0;
        for(int i=0; i<seats.size(); i++){
            out = out + abs(seats[i]-students[i]);
        }

        return out;        
    }
};