class Solution:
    def rob(self, nums: list[int]) -> int:
        prev_house1 = 0
        prev_house2 = 0
        for i in nums:
            current_house = max(prev_house1,prev_house2 + i) 
            #compare the max robbing amount to check the best robbing.
            prev_house2 = prev_house1 #skip
            prev_house1 = current_house #cash+best2back
        return prev_house1