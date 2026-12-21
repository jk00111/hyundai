package iit.hdLims.rs.controller;

import java.util.List;

import iit.hdLims.rs.service.Rs04Service;
import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs04VO;
import iit.hdLims.rs.vo.Rs05VO;
import iit.hdLims.util.CommonUtil;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.rte.psl.dataaccess.util.EgovMap;

@Controller
public class Rs04Controller {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Rs04Service rs04Service;

	/**
	 * 표준균주 계대 일정
	 * @return "/rs/rs0401M"
	 * @exception Exception
	 */
    @RequestMapping("rs/rs0401M.lims")
    public String rs0401M(Model model, Rs05VO rs05VO) throws Exception {
    	model.addAttribute("rs05VO", rs05VO);
        return "/rs/rs0401M";
    }
    /**
	 * 표준균주 계대 일정
	 * @return List<Rs01VO>
	 * @exception Exception
	 */
    @RequestMapping("rs/selectRs0401MleftLst.lims")
    @ResponseBody
    public List<Rs01VO> selectRs0401MleftLst(Model model, Rs01VO rs01VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return rs04Service.selectRs0401MleftLst(map);
    }
    /**
	 * 표준균주 계대 일정 월별
	 * @return List<Rs01VO>
	 * @exception Exception
	 */
    @RequestMapping(value="rs/selectRs0401MRightLst.lims", method=RequestMethod.POST)
    @ResponseBody
    public List<EgovMap> selectRs0401MRightLst(Model model, @RequestBody Rs04VO rs04VO) throws Exception {
    	EgovMap map = CommonUtil.voToEgovMap(rs04VO);
        return rs04Service.selectRs0401MRightLst(map);
    }
}
