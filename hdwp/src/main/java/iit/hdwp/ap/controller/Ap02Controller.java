package iit.hdwp.ap.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.ap.service.Ap02Service;
import iit.hdwp.ap.vo.ApprVO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ap02Controller {

	@Autowired
    private Ap02Service ap02Service;

	/**
	 * 진행함 화면
	 * @return "/ap/ap0201m"
	 * @exception Exception
	 */
    @RequestMapping(value="ap/ap0201m.hdwp")
    public String apprIng(Model model,ApprVO apprVO) throws Exception {
    	model.addAttribute("apprVO", apprVO);
        return "/ap/ap0201m";
    }

    /**
	 * 진행 목록 조회
	 * @param ApprVO
	 * @return List<ApprVO>
	 * @exception Exception
	 */
    @RequestMapping(value="ap/selectListApprIng.hdwp")
	@ResponseBody
	public List<ApprVO> selectListApprIng(HttpServletRequest request,ApprVO apprVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(apprVO);
    	egovMap.put("userId",userVO.getUserId());
		return ap02Service.selectListApprIng(egovMap);
	}

}
