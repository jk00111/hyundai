package iit.hdwp.ra.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdwp.mn.vo.UserInfoVO;
import iit.hdwp.ra.service.Ra03Service;
import iit.hdwp.ra.vo.Ra03VO;
import iit.hdwp.util.CommonUtil;
import iit.hdwp.util.SessionCheck;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Ra03Controller {
	@Autowired
	private Ra03Service ra03Service;

	/**
	 * 분석결과조회 화면
	 * @return "/ra/ra0301M"
	 * @exception Exception
	 */
    @RequestMapping(value="ra/ra0301M.hdwp")
    public String resultSearch(Model model, Ra03VO ra03VO) throws Exception {
    	model.addAttribute("ra03VO", ra03VO);
        return "/ra/ra0301M";

    }

    /**
   	 * 의뢰/결과 조회
   	 *
   	 * @param Ra03VO
   	 * @return List<Ra03VO>
   	 * @throws Exception
   	 * @retrun List<Ra03VO>
   	*/
   	@RequestMapping("ra/resultSearchList.hdwp")
   	@ResponseBody
   	public List<Ra03VO> resultSearchList(HttpServletRequest request, Ra03VO Ra03VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Ra03VO);
   		UserInfoVO userInfoVO = SessionCheck.getSession(request);
   		egovMap.put("userId", userInfoVO.getUserId());
   		egovMap.put("labSeYn", userInfoVO.getLabSeYn());
   		return ra03Service.resultSearchList(egovMap);
   	}
   	
    /**
   	 * 의뢰/결과 조회(메인화면에서접속)
   	 *
   	 * @param Ra03VO
   	 * @return List<Ra03VO>
   	 * @throws Exception
   	 * @retrun List<Ra03VO>
   	*/
   	@RequestMapping("ra/resultSearchListMain.hdwp")
   	@ResponseBody
   	public List<Ra03VO> resultSearchListMain(HttpServletRequest request, Ra03VO Ra03VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(Ra03VO);
   		UserInfoVO userInfoVO = SessionCheck.getSession(request);
   		egovMap.put("userId", userInfoVO.getUserId());
   		egovMap.put("labSeYn", userInfoVO.getLabSeYn());
   		return ra03Service.resultSearchListMain(egovMap);
   	}
   	
   	/**
   	 * 확인일자 업데이트
   	 * */
 	@RequestMapping(value="ra/reqConfmDateUpdate.hdwp", method=RequestMethod.POST)
   	@ResponseBody
   	public int reqConfmDateUpdate(HttpServletRequest request, @RequestBody Ra03VO ra03VO) throws Exception {
   		EgovMap egovMap = CommonUtil.voToEgovMap(ra03VO);
   		return ra03Service.reqConfmDateUpdate(egovMap);
   	}
}
