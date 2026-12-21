package iit.hdLims.mn.service.impl;

import iit.hdLims.mn.dao.LgDAO;
import iit.hdLims.mn.service.LgService;
import iit.hdLims.mn.vo.UserInfoVO;
import iit.hdLims.util.CommonUtil;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class LgServiceImpl extends EgovAbstractServiceImpl implements LgService {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private LgDAO lgDAO;

	@Override
	public UserInfoVO loginCheck(UserInfoVO userInfoVO) {
		try {
			Integer userIdCnt = lgDAO.selectUserIdCheck(userInfoVO);

			if (userIdCnt == 1) {

				Integer userPwCnt = lgDAO.selectUserPwCheck(userInfoVO);

				if (userPwCnt == 1) {
					EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
					userInfoVO = (UserInfoVO) CommonUtil.mapToObject(lgDAO.selectUserInfoCheck(map), UserInfoVO.class);

					if ("N".equals(userInfoVO.getUseYn())) { // 사용여부확인
						userInfoVO.setMessage("LOGIN_NOT_FLAG");
					} else if("Y".equals(userInfoVO.getEndUser()) && "N".equals(userInfoVO.getUseYn())) { // 퇴직여부확인, 사용여부/퇴직여부 중복시에도 접속 가능
						userInfoVO.setMessage("LOGIN_NOT_IP");
					} else {

						userInfoVO.setMessage("LOGIN_SUCESS");

						// 로그 기록 처리
						HttpServletRequest req = ((ServletRequestAttributes) RequestContextHolder.currentRequestAttributes()).getRequest();
						String ip = req.getHeader("X-FORWARDED-FOR");
						if (ip == null) {
							ip = req.getRemoteAddr();
						}
						userInfoVO.setUserIp(ip);
						//logDAO.insertLoginLog(userInfoVO);
					}
				} else {
					//패스워드 틀림
					userInfoVO.setMessage("LOGIN_NOT_PW");
				}
			} else {
				//등록된 아이디 없음.
				userInfoVO.setMessage("LOGIN_NOT_ID");
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return userInfoVO;
	}

	@Override
	public UserInfoVO groupWareLoginCheck(UserInfoVO userInfoVO) {
		EgovMap map = CommonUtil.voToEgovMap(userInfoVO);
		UserInfoVO userVO = new UserInfoVO();
		try {
			userVO = (UserInfoVO) CommonUtil.mapToObject(lgDAO.selectGrpWareUserInfoCheck(map), UserInfoVO.class);
			userVO.setMessage("LOGIN_SUCESS");
		} catch (Exception e) {
			e.printStackTrace();
		}
		return userVO;
	}

}
