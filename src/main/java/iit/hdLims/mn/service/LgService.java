package iit.hdLims.mn.service;

import iit.hdLims.mn.vo.UserInfoVO;

public interface LgService {

	public UserInfoVO loginCheck(UserInfoVO userInfoVO);

	public UserInfoVO groupWareLoginCheck(UserInfoVO userInfoVO);

}
