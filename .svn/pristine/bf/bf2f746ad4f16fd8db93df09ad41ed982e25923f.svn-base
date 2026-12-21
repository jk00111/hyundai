package iit.hdLims.cm.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import iit.hdLims.cm.service.Cm10Service;
import iit.hdLims.cm.vo.TkawyVO;
import iit.hdLims.util.CommonUtil;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Cm10Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm10Service cm10Service;
	
	/**
	 * 수검내용선택 팝업
	 *
	 */
	 @RequestMapping(value="cm/cm1001P.lims")
	    public String cm1001P() throws Exception {
	    	return "/cm/pop/cm1001P";
	    }
	 /**
		 * 수검내용 목록 조회
		 * @param tkawyVO
		 * @return List<TkawyVO>
		 * @exception Exception
		 */
	    @RequestMapping(value="io/selectListkawy.lims", method=RequestMethod.POST)
		@ResponseBody
		public List<TkawyVO> selectListkawy(HttpServletRequest request, @RequestBody TkawyVO tkawyVO) throws Exception {
			EgovMap egovMap = CommonUtil.voToEgovMap(tkawyVO);
			return cm10Service.selectListkawy(egovMap);
		}
}
