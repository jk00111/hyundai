package iit.hdLims.cm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.cm.service.Cm09Service;
import iit.hdLims.cm.vo.ComplainVO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm09Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm09Service cm09Service;

	/**
	 * 컴플레인선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm0901P.lims")
	    public String cm0901P() throws Exception {
	    	return "/cm/pop/cm0901P";
	    }

 	/**
	 * 컴플레인 목록 조회
	 * @param ComplainVO
	 * @return List<ComplainVO>
	 * @exception Exception
	 */
    @RequestMapping(value="cp/selectListComplain.lims")
	@ResponseBody
	public List<ComplainVO> selectListComplain(HttpServletRequest request, ComplainVO cpVO) throws Exception {
		EgovMap egovMap = CommonUtil.voToEgovMap(cpVO);
		return cm09Service.selectListComplain(egovMap);
	}
}
