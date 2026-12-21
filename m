Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897079;
	b=u5dbymxHUrOeNJqdBevXJhPYPgfbMKCj7aKfPUVqsJluO2Xaq0+serzeG712z7Id3E3Y
	 tQW+r3H//tepP4foSCZewilHK1ABDx1ul26uL3uHudBkrE6db+Fb2nRNXETX/gjhaapuu
	 6MIzxTWXC/AY+NAWQ2K229vw4Oj11Dx8X5iukIZwcoMHZB6MQ1H9VteA8mVXChxzS+vbn
	 uNK8QmvwHFN9DaYXFrI/mduL/hBaWoYPG/vHHY7mBVl+0Q8nLcaK2XAGUXQ63F4VAX1jz
	 JG0KhEnQ+OA5HgG7RDD5dFdNOETMSBSCbbKFWwkOCfGF7LZRFoYket9IECOeFxIdkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897079;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YGQAVPPCIJGoKBXne07l0mMHX5GQYcfYoi5qYQYpaHI=;
	b=1rf/2sjqIV1PJyXXkuy1Jf2noOYSTABRjRfQhCAz5F7Y6JUXc6D0FSYuS1m8ylW9oPM5
	 VaDZ6nrm88YGYNCEZlcoVhY2lTwRn3ONt0fE9qKRgXxNUmoIX6+ecbn1AC5xxb1bzGjYZ
	 aDFRuRN8gGw+GMX5U5Wl4BkNZrdN7s/6p27hdEEWPpuSdMF+UnljpAYp5Y36fznfydImm
	 jl1d7gO2tIVt9TD6/yr4xlroynvnpuKbMiYE4MWeFI+VdSD1sQ98b8cL8aFWVPglsf0+N
	 21I3pQIzXZ8MJmN4/hfdlWztPNOZDJx6ZJ720JMVmTFfGVil4jDlEAdAb4xZU3MjMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aejo1tHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60130606A333;
	Mon, 21 Dec 2026 23:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aejo1tHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA7D1F000DA;
	Mon, 21 Dec 2026 23:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897079;
	bh=YGQAVPPCIJGoKBXne07l0mMHX5GQYcfYoi5qYQYpaHI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=aejo1tHqogZRrdAjFA/9gzDRfbj51PdlePsaGG3Om8obx3tDuWAFVg1i7Y7YXbW2N
	 VzrVTAAQc/v+y6t/lyHeMotU0FVfBKYNDUqTpL0gjpDCfluQK8ugMW2qG80CVHUjYG
	 akWR6LiClqm3WYVWhCZxXHfUbJpIE6sHmRmipl+Tj39rhc5tiaKcfDRSzqaEvZQgQ4
	 jyUT01VApe+f29Z5bVaXz7JDPkbrgkK3no/0j7pRMZ//Hsc1DhCJuQ4ru93WnzLXf6
	 Ka8CLY8Uw+v226r0Wi+RzYK4/J82pK14iU43jILWgdKmEIajsnNe75r4YheDEViyXD
	 5kUH/VJYSl7zg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 2D95B3809A0D;
	Mon, 21 Dec 2026 23:51:19 +0000 (UTC)
Subject: Re: [GIT PULL] alpha updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayZNJRQEnIL-0G4O@z440.darklands.se>
References: <ayZNJRQEnIL-0G4O@z440.darklands.se>
X-PR-Tracked-List-Id: <linux-alpha.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayZNJRQEnIL-0G4O@z440.darklands.se>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git tags/alpha-for-v7.5-tag
X-PR-Tracked-Commit-Id: cd78cfa52d91ff74db1799c26933796de0689747
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7b67bac3c60e3ff3e7292cd7b2b39bb22f347fec
Message-Id: <179789707798.470419.3339823737720978823.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:51:17 +0000
To: Magnus Lindholm <linmag7@gmail.com>
Cc: torvalds@linux-foundation.org, linmag7@gmail.com, richard.henderson@linaro.org, mattst88@gmail.com, namhyung@kernel.org, m.szyprowski@samsung.com, kuba@kernel.org, linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-alpha@vger.kernel.org
List-Id: <linux-alpha.vger.kernel.org>
List-Post: <mailto:linux-alpha@vger.kernel.org>
List-Help: <mailto:linux-alpha+help@vger.kernel.org>
List-Subscribe: <mailto:linux-alpha+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-alpha+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-alpha+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 10:23:49 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git tags/alpha-for-v7.5-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7b67bac3c60e3ff3e7292cd7b2b39bb22f347fec

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
