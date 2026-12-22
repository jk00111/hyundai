package iit.hdwp.ap.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.ap.service.Ap04Service;
import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ap04Controller {

	@Autowired
    private Ap04Service ap04Service;

	/**
	 * 반송함 화면
	 * @return "/ap/ap0401m"
	 * @exception Exception
	 */
    @RequestMapping(value="ap/ap0401m.hdwp")
    public String apprReject() throws Exception {
        return "/ap/ap0401m";
    }

    /**
	 * 반송 목록 조회
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/selectListApprReject.hdwp")
	@ResponseBody
	public List<ApprVO> selectListApprReject(HttpServletRequest request,ApprVO apprVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
    	egovMap.put("userId",userVO.getUserId());
		return ap04Service.selectListApprReject(egovMap);
	}

    /**
	 * 결제 삭제
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/delAppr.hdwp")
	@ResponseBody
	public Integer delAppr(HttpServletRequest request,@RequestBody ApprVO apprVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
    	egovMap.put("userId",userVO.getUserId());
		return ap04Service.delAppr(egovMap);
	}

}
