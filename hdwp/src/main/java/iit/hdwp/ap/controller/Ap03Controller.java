package iit.hdwp.ap.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.ap.service.Ap03Service;
import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ap03Controller {

	@Autowired
    private Ap03Service ap03Service;

	/**
	 * 완료함 화면
	 * @return "/ap/ap0301m"
	 * @exception Exception
	 */
    @RequestMapping(value="ap/ap0301m.hdwp")
    public String apprEnd() throws Exception {
        return "/ap/ap0301m";
    }

    /**
	 * 완료 목록 조회
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/selectListApprEnd.hdwp")
	@ResponseBody
	public List<ApprVO> selectListApprEnd(HttpServletRequest request,ApprVO apprVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
    	egovMap.put("userId",userVO.getUserId());
		return ap03Service.selectListApprEnd(egovMap);
	}

}
