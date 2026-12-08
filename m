Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698405;
	b=tmSdaXd+0cjajdYg6f2dXeIKVhhPqXg5Fh5+yuoVh+TpMjIIETezaXYSC6udHlC5x4Sl
	 48jAVBsvkW+np3lsIwNEIx5vrtVeSUzpznPEbDIH9nJS6Gygvd3gS0BanuVSCHa2mi1D5
	 EqwdyMeXL/u/gLvKyDJirMZod4yb5rc4Ao8Jq8/d4fZoybKsh7G1rtcgD6tE37wLvTC/H
	 DE6jRaSvw+GLWIkG2LY+l7NWqBE6YHYHDbVgXLcBPDa9Atb0I7IRlHbfqMRSnIvYvtSrs
	 XFWpuCzadfQw9hhCE5YM0GYndMs7vr3LNRghJsiv15j5YwbQJYB4Nag3H6PYeCFHUyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
	b=KhTkb/36B81k1S116wCNRgks2NM0yHntkwmV8h9A9wxNL8iCfZ86aUxNwTAHmjUd+69/
	 KNOjz99LxQHKfQkyU7NKZ934jvSVNnbLruRpMizql6Si5U3U5BWKlppYc0i0vnmI19sCm
	 XNVmCSdN48kYoUkcKZ68VSKwsqroKE+6LcsDAwNleEjNr62k2uR7KBD38e0SFDj4wLDXp
	 eaCOwkvGGCV0Ji5TvRabL29UGyPnlTgT5ObiM4AxinRHa2EzlVWDv1039oya1SsqujE9M
	 SyFDaVuA+M7KaRPIP/wNFWPnY5T4Ov5qtgl93HqABd3jgYWJhKVFoUpudYyNm37SWaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg1PGrcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F4F606A32D
	for <linux-alpha@vger.kernel.org>; Tue,  8 Dec 2026 02:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg1PGrcf
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b00804c30aso4079671fa.1
        for <linux-alpha@vger.kernel.org>; Mon, 07 Dec 2026 18:53:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698403; cv=none;
        d=google.com; s=arc-20260327;
        b=hdWXidu8CIp/gM3bLGyL4F9JRFGQeKX8dcPzymmjLclNVVZeGiIT5YB8/HXtSoY7Nl
         +RMAM81k6jwiQaVMJqAYjFQdr1i+N1dUte4qSKVNh5l2MeCDro0IM4LRFH0hkpugoHE6
         vQMXSSZXdIP3K5uvGE8PeDetbo/Z/i+MlLohajmxJYmg22V5JJeMFFMxNIQCGHjI0iFa
         jg/cHshujNCPwpeAo7rW5CapAvjK6A/OCZ4mHECv04xA3YEhLjIXYsoRYCMegS245WPK
         aCo79bt2mLpZgCCbim4qy1WZ5zAxGtE5QVze+GV1FMT0XxRdInasv5scIhLaavK8Tnit
         /1IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        fh=VA6iDRyR4XHXfnfT2y7CssSE0jaoRElXxvTGSfI0CLA=;
        b=Nb5GESwAUfXcRrpGVGHltWR0Vwv3Q96gEGfqvsSzpVLwxWB/mqBBK/0ZTX+9cRneaK
         dM8cQKEd21/lvwXk/MeZKATvpbSV1uDByRd56Cc35c4lYjKKohEfl4nu7XdfRjDm8sAl
         Yl/uR5X627C+wZBBqY2mviGtWGff8tK9HYIGzUGDJspRWB/tnS5yEyuaZksOd1Oilim4
         UYYZnrWv7idBTIWbajGBUr/SOvUQRnRBexmLXVod9DK3zDzpUKSiTxYLL8IpobtWuFzk
         3dlqWu0Rtmv4Hgo403tVD2vm+jONwV50U1EKpL6hr1ko9ypbnvCYX6bER8dCjOGPMiHO
         W1Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698403; x=1797303203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        b=Zg1PGrcf9Md6+g3WtVwE5a1ZXhuGpSJ6DHLs2ok1IftteOzXUhk3hP0RxKVf4KWpvz
         7eTB/HYeAl4lCEkd8/0cLID0k/j7/nbUZGfMpUCuDR4/Z0WiGxmzb15Z24uH903QJ6np
         ABSg2Kc8RJorxjYNUhvF2Uto64qZ4BHtkreesumWFLMtKxp2xqS/scM7BVZHjvbhidtQ
         2GCfzPB4xT2k1Z2k5XreNqtJxpxq5UDVCa6F2VyxY8owUhvYezOe30htzy69CTLRMNXQ
         4OibH2EpTpUJxCYiKpC+GsKusU8zyKce1ahGIRSmWWHAuaMKDuubutoxzgOYQ3dSS9Jp
         BqQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698403; x=1797303203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hG6qG2IbLSTsds9N84friqw7tmveZNaeqkTqCdwzSo=;
        b=NB/jbMoa6QL5IbvckcdPLt5eBhgj1l9JuW90kOffzd26V9nveNfIJoRKTuzu7UhAXc
         577otCounqPO1g8yJWObrKTcuzFfgUEbtRJoLMTWHGde5wLU3DiahQJukp8H1p67xo9v
         j3pHTvy7wtXUR95r0zUBWwxmCxZCpyssZkmhFJp7MF8shgXRraGLgF3hEo/YepwjXNK2
         9/W8SJy9CMH1+llx09XNZoQLUhUj7+oesqLOfiDTCHKzGY9y8sQbtN0wdOV/EvZn9xca
         oPqZ2Vp7FPWQ+LFnHaZxWH4WClnOfPd8ncjD2uaWfqilUWZVvFEq0vTlhGdpJizz5LW9
         O4Dw==
X-Forwarded-Encrypted: i=1; AL+hErHBa1Z4JH594+8pgJ6UF+kpzxdTp3iJBQm4N1zOc2YdSOcBhdT21haeomCf7scE8qbFXwEWIHxU9Emq/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPqBV8EeuvPNw4zi2OCfWPLfxTDfj1H4Mu3bfeGDbmoiIAbZ+4
	s3josZ/fmKN13hhKti2uzsx3oGPH1IzjKzVKUZ0l806YOcyGXaYZX6Z2ewvHn2ldBmxr+iacwVv
	dWZ3P6DLugPHoe4PTkL9Ndb1d9GjYyOU=
X-Gm-Gg: AZFdTZdxJYZIlNHRjmyzt+SPJAxUw7q6AycNxaucS4N9O8OFtmuqIWaiFEx6nWDk0B9
	gUbVdwVZNgAoI/icweXmXghpk9ZIbhaKh7BL77e6KH0xeqEQvmrerjKuxMlAV682D1MwlFeVHsv
	3GHTI2vUlgFIOa0MshZPBsi/DHxOybWtoG/zHrBBpGqBDsf90d/22f/VVn4u8HA9rf6f2TRb2qj
	qn5URvhqsimIH6zQkD0glW6JXcRoFPOZQ4XnYMwCrBW05enW59bD73996PxJQ99pNBWYfUriRR7
	tgH6DV2ARqiOffBvypq+7lHk3Y1BdgLabT1d0nL7zhBHwAwFlQAAGsUg0PHQDV7ig8BIj/OkQqB
	esYj7LbXoEgNa1fnDQ+indgydOiyEzXOh3Mf8qXCt+G57mwajlcP/JLWBhE2p35oHO8EWtkKbUw
	PabyTITfRWlb/aNsH3ppQoA86c6mf4Efr5bjTKrHAeYHgGreqcmJC2tFAPnC+kbVZmUo1LKRhfV
	iU44UB6FC248VArwJ8krv9XTFtlFMDVFDo=
X-Received: by 2002:a05:6512:b83:b0:5c3:9dc7:153d with SMTP id
 2adb3069b0e04-5c3a90007c2mr271143e87.31.1796698402909; Mon, 07 Dec 2026
 18:53:22 -0800 (PST)
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127165626.1352471-1-linmag7@gmail.com> <20261127165626.1352471-3-linmag7@gmail.com>
In-Reply-To: <20261127165626.1352471-3-linmag7@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 7 Dec 2026 21:53:09 -0500
X-Gm-Features: Aa3M54ruNqPAxjgaIVMtyEkprxMJOs2VEHBdNjSbEasjLCZ6BqAbc8Vu5I8M1jA
Message-ID: <CAEdQ38EOTQDedc8Z2ky0XAmstJgtJggj5uYXaUVRbKOrpkTvQQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] alpha: enable contiguous memory allocation for
 coherent DMA
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, linux-kernel@vger.kernel.org, 
	linux-alpha@vger.kernel.org, m.szyprowski@samsung.com, kuba@kernel.org, 
	u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:57=E2=80=AFAM Magnus Lindholm <linmag7@gmail.com=
> wrote:
> Select HAVE_DMA_CONTIGUOUS and reserve a default CMA area after the
> machine has initialized its DMA windows. Prefer top-down placement
> below the direct-map and usable RAM limits. Skip the default reservation
> when no direct-map window exists. Explicit cma=3D ranges retain their
> generic override semantics; top-down placement is a preference, not a
> hard lower bound excluding the first 16 MiB.

I had to read the last sentence a few times. Out of context, "a hard
lower bound excluding the first 16 MiB" doesn't say what it's ruling
out. Maybe something like:

  An explicit cma=3D base is still honored. Allocating top-down keeps
  the default area out of the first 16 MiB in practice, but doesn't
  guarantee it.

if that's what you meant.

[...]

> try_again:
> - cpu_addr =3D (void *)__get_free_pages(gfp | __GFP_ZERO, order);
> + /* A low-memory retry must not return the same unsuitable CMA pages. */
> + page =3D (gfp & GFP_DMA) ? NULL :
> + dma_alloc_contiguous(dev, size, gfp, dev_to_node(dev));
> + if (page)
> + cpu_addr =3D page_address(page);
> + else
> + cpu_addr =3D alloc_pages_exact(size, gfp | __GFP_ZERO);

The memset() a few lines down now zeroes both paths, so __GFP_ZERO
only makes the buddy path clear the buffer twice. It was redundant before
this patch too, but now the memset() is what zeroes the CMA buffers, so
it's the one to keep:

cpu_addr =3D alloc_pages_exact(size, gfp);

[...]

> + if (__direct_map_size) {
> + bool bottom_up =3D memblock_bottom_up();
> +
> + memblock_set_bottom_up(false);
> + dma_contiguous_reserve(min_t(phys_addr_t, __direct_map_size,
> +     PFN_PHYS(max_low_pfn)));
> + memblock_set_bottom_up(bottom_up);
> + }

quirk_cypress() in pci.c can shrink __direct_map_size later, at PCI
enumeration. On a Tsunami or CIA box with a Cy82C693 and more than
2 GiB, the window is cut to 0x7ff00000, but the CMA area was already
placed to end at 0x80000000, so its top 1 MiB sits outside the window.
Those machines all have an IOMMU, so buffers from that last 1 MiB would
just get SG mappings. Probably not worth handling.
