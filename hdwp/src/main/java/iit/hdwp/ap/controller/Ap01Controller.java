package iit.hdwp.ap.controller;

import iit.hdwp.ap.service.Ap01Service;
import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ap01Controller {

	@Autowired
    private Ap01Service ap01Service;

    /**
	 * 미결함 화면
	 * @return "/ap/ap0101m"
	 * @exception Exception
	 */
    @RequestMapping(value="ap/ap0101m.hdwp")
    public String apprSuspense() throws Exception {
        return "/ap/ap0101m";
    }

    /**
	 * 미결 목록 조회
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/selectListSuspense.hdwp")
	@ResponseBody
	public List<ApprVO> selectListSuspense(HttpServletRequest request,ApprVO apprVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
    	egovMap.put("userId",userVO.getUserId());
		return ap01Service.selectListSuspense(egovMap);
	}

}
