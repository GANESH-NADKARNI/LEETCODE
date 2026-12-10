class Solution {
public:
    vector<int> arrayChange(vector<int>& nums, vector<vector<int>>& operations) {
        unordered_map<int,int> mp;
        for(int i = 0; i < nums.size(); i++){
            mp[nums[i]] = i;
        }

        for(auto& op:operations){
            int new_val = op[1],old_val = op[0];

            if(mp.find(old_val) != mp.end()){
                int i = mp[old_val];
                nums[i] = new_val;

                mp[new_val] = i;
                mp.erase(old_val);

            }
        }
        return nums;

    }
};