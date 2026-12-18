
class Solution {
public:
    int minimumSum(int num) {
        vector<int> vd;
        while(num != 0) {
            vd.push_back(num % 10);
            num = num / 10;
        }
        sort(vd.begin(), vd.end());
        int num1 = vd[0] * 10 + vd[2];
        int num2 = vd[1] * 10 + vd[3];
        return num1 + num2;
    }
};