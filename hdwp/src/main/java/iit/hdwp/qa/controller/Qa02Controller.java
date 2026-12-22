package iit.hdwp.qa.controller;

import iit.hdwp.in.vo.In01VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.qa.service.Qa02Service;
import iit.hdwp.qa.vo.AuintVO;
import iit.hdwp.qa.vo.QnaVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Qa02Controller {

	@Autowired
	private Qa02Service qa02Service;

	/**
	 * 유권해석 페이지 이동
	 * @return "/qa/qa0201M"
	 * @exception Exception
	 */
    @RequestMapping(value="qa/qa0201M.hdwp")
    public String qa0201M(HttpServletRequest request, Model model) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	model.addAttribute("userInfoVO", userInfoVO);
        return "/qa/qa0201M";
    }

    /**
	 * 유권해석 등록 페이지 이동
	 * @return "/qa/qa0201I"
	 * @exception Exception
	 */
    @RequestMapping(value="qa/qa0201I.hdwp")
    public String qa0201I(HttpServletRequest request, Model model, AuintVO auintVO) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	boolean auth = true;
    	model.addAttribute("viewMode", auintVO.getViewMode());
    	if(auintVO.getAuintIdx() == null){
    		auintVO.setCreateId(userInfoVO.getUserId());
    		auintVO.setCreateNm(userInfoVO.getUserNm());
    	}else{
    		EgovMap egovMap = CommonUtil.voToEgovMap(auintVO);
    		auintVO = qa02Service.selectAuint(egovMap);
    		if(!auintVO.getCreateId().equals(userInfoVO.getUserId())){
    			auth = false;
    		}
    		if(userInfoVO.getLabSeYn().equals("Y")){
    			auth = true;
    		}
    		
    	}
    	model.addAttribute("auintVO", auintVO);
    	model.addAttribute("userInfoVO", userInfoVO);
    	model.addAttribute("auth", auth);
    	return "/qa/qa0201I";
    }

    /**
	 * 유권해석 조회
	 * @param AuintVO
	 * @return AuintVO
	 * @exception Exception
	 */
    @RequestMapping(value="qa/selectAuint.hdwp")
	@ResponseBody
	public AuintVO selectAuint(HttpServletRequest request, AuintVO auintVO) throws Exception {
    	EgovMap egovMap = CommonUtil.voToEgovMap(auintVO);
		auintVO = qa02Service.selectAuint(egovMap);
    	return auintVO;
	}


    /**
	 * 유권해석 목록 조회
	 * @param tkawyVO
	 * @return List<TkawyVO>
	 * @exception Exception
	 */
    @RequestMapping(value="qa/selectListAuint.hdwp")
	@ResponseBody
	public List<AuintVO> selectListAuint(HttpServletRequest request,AuintVO auintVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(auintVO);
		return qa02Service.selectListAuint(egovMap);

	}

    /**
	 * 유권해석 저장
	 * @return Integer
	 * @exception Exception
	 */
    @RequestMapping(value="qa/saveAuint.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public Integer saveQna(HttpServletRequest request, @RequestBody AuintVO auintVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(auintVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return qa02Service.saveAuint(egovMap);
	}
    
    /**
     * 유권해석 삭제
     */
    @RequestMapping("qa/auintDelete.hdwp")
	@ResponseBody
	public int auintDelete(HttpServletRequest request,  AuintVO auintVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(auintVO);		
		return qa02Service.auintDelete(egovMap);
	}
    
    @RequestMapping(value="qa/qa0201p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,AuintVO auintVO) throws Exception {
		model.addAttribute("auintVO", auintVO);
		return "qa/qa0201p";
    }

}
