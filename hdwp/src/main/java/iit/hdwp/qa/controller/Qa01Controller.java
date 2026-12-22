package iit.hdwp.qa.controller;

import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.in.vo.In01VO;
import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.qa.service.Qa01Service;
import iit.hdwp.qa.vo.QnaVO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.apache.logging.log4j.util.Strings;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Qa01Controller {

	@Autowired
	private Qa01Service qa01Service;

	@Autowired
	private Cm07Service cm07Service;


	/**
	 * 질의답변조회 페이지 이동
	 * @return "/qa/qa0101M"
	 * @exception Exception
	 */
    @RequestMapping(value="qa/qa0101M.hdwp")
    public String qa0101M(HttpServletRequest request,Model model) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	model.addAttribute("userInfoVO", userInfoVO);
        return "/qa/qa0101M";
    }

    /**
	 * 질의등록 페이지 이동
	 * @return "/qa/qa0101I"
	 * @exception Exception
	 */
    @RequestMapping(value="qa/qa0101I.hdwp")
    public String qa0101I(HttpServletRequest request,Model model, QnaVO qnaVO) throws Exception {
    	int qnaIdx = 0;
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);
    	if(qnaVO.getQnaIdx() == null){
			qnaVO.setReqDeptCd(userInfoVO.getDeptCd());
			qnaVO.setReqDeptNm(userInfoVO.getDeptNm());
			qnaVO.setReqUserId(userInfoVO.getUserId());
			qnaVO.setReqUserNm(userInfoVO.getUserNm());
			qnaVO.setQnaState("P17001");
    	}else{
    		EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
    		egovMap.put("userId",userInfoVO.getUserId());
    		egovMap.put("labSeYn",userInfoVO.getLabSeYn());
    		qnaVO = qa01Service.selectQna(egovMap);

    		//추가
    		qnaIdx = qnaVO.getQnaIdx();

    		String qState = qnaVO.getQnaState();
    		String lUserId = userInfoVO.getUserId();
    		String aUserId = qnaVO.getAnswerUserId();



    		if(!qState.equals("P17005")){
    			if(!lUserId.equals(aUserId) ){
    				qnaVO.setAnswerContent("");
    			}
    		}

    		//알람해제
			if(Strings.isNotEmpty(qnaVO.getAlertId())){
				EgovMap map = CommonUtil.voToEgovMap(qnaVO);
				map.put("userId", userInfoVO.getUserId());
				cm07Service.alertInfoConfmDtUpdate(map);
			}
    	}
    	model.addAttribute("qnaIdx", qnaIdx);
    	model.addAttribute("qnaVO", qnaVO);
    	model.addAttribute("userInfoVO", userInfoVO);
        return "/qa/qa0101I";
    }

    /**
	 * 질의등록 조회
	 * @param TkawyVO
	 * @return TkawyVO
	 * @exception Exception
	 */
    @RequestMapping(value="qa/selectQna.hdwp")
	@ResponseBody
	public QnaVO selectQna(HttpServletRequest request, QnaVO qnaVO) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);

    	EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
    	egovMap.put("userId",userInfoVO.getUserId());
    	egovMap.put("labSeYn",userInfoVO.getLabSeYn());
    	qnaVO = qa01Service.selectQna(egovMap);

    	String qState = qnaVO.getQnaState();
		String lUserId = userInfoVO.getUserId();
		String aUserId = qnaVO.getAnswerUserId();

		if(!qState.equals("P17005")){
			if(!lUserId.equals(aUserId) ){
				qnaVO.setAnswerContent("");
			}
		}

    	return qnaVO;
	}

    /**
	 * 질의 답변 결재
	 */
    @RequestMapping(value="qa/selectQnaApproval.hdwp")
	@ResponseBody
	public QnaVO selectQnaApproval(HttpServletRequest request, QnaVO qnaVO) throws Exception {
    	UserInfoVO userInfoVO = SessionCheck.getSession(request);

    	EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
    	egovMap.put("userId",userInfoVO.getUserId());
    	egovMap.put("labSeYn",userInfoVO.getLabSeYn());
    	qnaVO = qa01Service.selectQna(egovMap);

    	String qState = qnaVO.getQnaState();
		String lUserId = userInfoVO.getUserId();
		String aUserId = qnaVO.getAnswerUserId();

    	return qnaVO;
	}


    /**
	 * 질의답변 목록 조회
	 * @param tkawyVO
	 * @return List<TkawyVO>
	 * @exception Exception
	 */
    @RequestMapping(value="qa/selectListQna.hdwp")
	@ResponseBody
	public List<QnaVO> selectListQna(HttpServletRequest request,QnaVO qnaVO) throws Exception {
    	UserInfoVO userVO = SessionCheck.getSession(request);
    	EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
    	egovMap.put("userId",userVO.getUserId());
    	egovMap.put("labSeYn",userVO.getLabSeYn());
		return qa01Service.selectListQna(egovMap);
	}

    /**
	 * 질의답변 저장
	 * @return Integer
	 * @exception Exception
	 */
    @RequestMapping(value="qa/saveQna.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public QnaVO saveQna(HttpServletRequest request, @RequestBody QnaVO qnaVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return qa01Service.saveQna(egovMap);
	}

    /**
	 * 답변등록자 저장
	 * @return Integer
	 * @exception Exception
	 */
    @RequestMapping(value="qa/updateAnswerUser.hdwp", method=RequestMethod.POST)
	@ResponseBody
	public Integer updateAnswerUser(HttpServletRequest request, QnaVO qnaVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return qa01Service.updateAnswerUser(egovMap);
	}

    /**
	 * 질의답변 삭제
	 * @return Integer
	 * @exception Exception
	 */
    @RequestMapping(value="qa/deleteQna.hdwp")
	@ResponseBody
	public int deleteQna(HttpServletRequest request,QnaVO qnaVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(qnaVO);
		UserInfoVO session = SessionCheck.getSession(request);
		egovMap.put("userId", session.getUserId());
		return qa01Service.deleteQna(egovMap);
	}

    @RequestMapping(value="qa/qa0101p.hdwp")
    public String popPrint(HttpServletRequest request, Model model ,QnaVO qnaVO) throws Exception {
		model.addAttribute("qnaVO", qnaVO);
		return "qa/qa0101p";
    }

}
